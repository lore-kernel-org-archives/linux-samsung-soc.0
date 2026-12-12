Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067595;
	b=heBMqJ0zacLig7JNdYarlohH47B5xl5GomMFyqlFm8tqhtH1pUtS5H9heoTWZCYohVwB
	 SxqbWPz+k2fdO7l+r3Mh0S4JFyvAfrmYf4bMJMRFsNI6Yh77/Btw/6ci2/GK70vWRQ46Z
	 zpEE8OQVEyNRI3PaRkD/VJz/5r/KAHgEPqUYTBtdL+pHPxEOl2ZHNQ30qsy/4zuxuGMFs
	 nAoQHcrgrmV/LW7XTiO6v9Pc+KslCnIe45OjIb9QyJhS5L1BD55kmWS4SnnxjoYNx2g3u
	 gjjp8Bb9v4G3J2O6ygKMTHCk0F7p3vTJOEbpPVcr6nkI8IDgL5KAHn2xhu61ZdwgkoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067595;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=AaQGgkcFVJnEaDumYth7nS4toAnYLHnWIrr2jEENf20=;
	b=2uwWcMbkTAyJdMj4XzaGk6gvezAhM/nGRgsnxfdKlPCFDRlJJlPQsYQ5PIlrYPhmf0yb
	 y6WUQrnH4FXX6su50vW/fOaHvSTpjKZuuMUCfx/kq0B+ANlN2dg5kadG6poJJ6WlWxWwi
	 B1Ujj5VjO9Q6w2/sBpeWpiutDZIDvWIaBHanL/UigU691G5PgRglblDQq6A0mPVIOCXvQ
	 ofsfZqkEU8e0cFVT7CKDqNTWPd65IvjlclX8NIff/Qp+jdA8xw+diQWBfwejGKMxzgX9O
	 U1yMgd3XVu+IM82Qaj+VI82CDfFSpBTNlB3Rria0SWNxw7fLrwooSmFyiNeKOfalvGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=BhHcNMV1;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 204BB606A32D;
	Sat, 12 Dec 2026 09:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 204BB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=BhHcNMV1
Received: from PKU.. (unknown [223.104.3.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad8cb4f;
	Sat, 12 Dec 2026 17:26:28 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: exynos-gsc: disable the IRQ before releasing m2m_dev
Date: Sat, 12 Dec 2026 17:26:27 +0800
Message-Id: <20261212092627.2751926-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa26993444a03a1kunm3feb95b2110efd
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZQ0hKVhodQx5DGBhISU1MGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSktPVUhVSUlOWVdZFhoPEhUdFFlBWU9LSFVKS0hKT0
	hMVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=BhHcNMV1nxoG47trGFB4H6PGS9UjayOiguC2i0ohGilongUulpKQDX2rg8fnAN9z9lAXgonbtrUWv+LMSrzlb5wSlB19FjaKmN2SfrlMKmNptUdWw2hp0enUK1L6mGNaOHLW6I5c/RR2eQh1SxhL0wOq9Jiiat9bEqrWqFKHeWs=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=AaQGgkcFVJnEaDumYth7nS4toAnYLHnWIrr2jEENf20=;
	h=date:mime-version:subject:message-id:from;

gsc_remove() releases the m2m device before the IRQ handler is gone.  Its
first statement is gsc_unregister_m2m_device(), which ends in
v4l2_m2m_release() freeing the struct v4l2_m2m_dev allocated by
v4l2_m2m_init() in gsc_probe().  The handler registered there with
devm_request_irq() is only released after gsc_remove() returns, when the
driver core runs devres_release_all().  An interrupt arriving in that window
runs gsc_irq_handler(); with ST_M2M_PEND set by gsc_m2m_device_run() it calls
v4l2_m2m_get_curr_priv(), which takes m2m_dev->job_spinlock on the freed
object.  The window is reachable while a stream is running and the device is
unbound or the module is removed.

A KASAN report for this path is included below; the freed object is the
v4l2_m2m_dev and the freeing stack is gsc_unregister_m2m_device() <-
gsc_remove().

Stop the handler at the top of gsc_remove(): disable the IRQ before
gsc_unregister_m2m_device().  The driver keeps using devm_request_irq(), so
the action is still released by devres_release_all() after gsc_remove()
returns.  disable_irq() keeps gsc_irq_handler() from being invoked in the
meantime and, when it actually disables the line, waits for a handler that
is already running (it calls synchronize_irq() internally), so no separate
synchronize_irq() call is needed.  The m2m device can then no longer be used
by the handler after v4l2_m2m_release() frees it, and no explicit free_irq()
is needed.  The rest of the teardown order is unchanged.

Fixes: 5d71833804a1 ("[media] gscaler: Add m2m functionality for the G-Scaler driver")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on 7.4.0-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y,
CONFIG_DEBUG_LOCK_ALLOC=y).  The unpatched kernel reports the use-after-free
on every run (3/3); with this version applied the same test produces no
report (1/1), while the removal window was still widened with a kretprobe
and a fake interrupt was still injected into it; the IRQ is disabled, so
gsc_irq_handler() does not run.

A reproducer is available privately on request.

[   11.298277] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
[   11.298298] Read of size 1 at addr ffff88800bf04a30 by task sh/106
[   11.298322] CPU: 0 UID: 0 PID: 106 Comm: sh Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
[   11.298354] Call Trace:
[   11.298360]  <IRQ>
[   11.298587]  v4l2_m2m_get_curr_priv+0x1c/0x60 [v4l2_mem2mem]
[   11.298630]  gsc_irq_handler+0x108/0x1d0 [exynos_gsc]
[   11.298656]  ? __pfx_gsc_irq_handler+0x10/0x10 [exynos_gsc]
[   11.298681]  __handle_irq_event_percpu+0x110/0x430
[   11.298702]  handle_irq_event+0x54/0xc0
[   11.299619] Allocated by task 83:
[   11.299670]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
[   11.299708]  gsc_register_m2m_device+0x149/0x220 [exynos_gsc]
[   11.299734]  gsc_probe+0x45d/0x500 [exynos_gsc]
[   11.299996] Freed by task 106:
[   11.300044]  kfree+0x31f/0x500
[   11.300054]  gsc_unregister_m2m_device+0x25/0x40 [exynos_gsc]
[   11.300079]  gsc_remove+0x30/0xd0 [exynos_gsc]
[   11.300189] The buggy address is located 560 bytes inside of
[   11.300189]  freed 1024-byte region [ffff88800bf04800, ffff88800bf04c00)

 .../media/platform/samsung/exynos-gsc/gsc-core.c   |    5 +++++
 1 file changed, 5 insertions(+)
diff --git a/drivers/media/platform/samsung/exynos-gsc/gsc-core.c b/drivers/media/platform/samsung/exynos-gsc/gsc-core.c
index 084db7654..f1f6066f6 100644
--- a/drivers/media/platform/samsung/exynos-gsc/gsc-core.c
+++ b/drivers/media/platform/samsung/exynos-gsc/gsc-core.c
@@ -1204,6 +1204,11 @@ static void gsc_remove(struct platform_device *pdev)
 {
 	struct gsc_dev *gsc = platform_get_drvdata(pdev);
 	int i;
+	int irq;
+
+	irq = platform_get_irq(pdev, 0);
+	if (irq > 0)
+		disable_irq(irq);
 
 	gsc_unregister_m2m_device(gsc);
 	v4l2_device_unregister(&gsc->v4l2_dev);
-- 
2.43.0
