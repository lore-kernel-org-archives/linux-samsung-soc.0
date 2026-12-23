Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043473;
	b=doGaTevOMOuF4kIbKk0Eq29PTX58vIBAOMIv5p1nFZFiQpgykpes9r8Tyzsds4DBn1pR
	 sbw5omFP0gzTtNI4X5Ia4uCbHJQk9Lc1YTxX5pX1phBHq4NMYfCkCRTZOvzLvL5YMhHep
	 xl0rGoV/Y/N7yl13dmVthussc1qz4qdoDerEXlv5SvPEWhX18RLc8WnAI5QNGtAHHjpUB
	 /8s3QywLkqY2QOcVx2lPbRs/Y2H4oY6xsoaicQeqNzE4hgOrjUTDU7PVPpC6KPGomFtna
	 9mxnVAu6x7J2rrlTLnOjCxbLXiwxJyRh9Fsm8e48fuZUcRzXZ2esgi/AvH0hQFaAetQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2uMI/2VngWXidm/4Yu4kIGWhFUz9TN5v/gz8LjK5KKY=;
	b=Mky4gy+PLD9/6d33BVGhLXim2OLZCjKTXaX8brMq8+wV901ovIA9/AwRx/cFyCONKn81
	 QIH5STowqCfusxofMZQ+kNaJPjuYfFST56d0XHbfAKKYQPL+Ewj7utEWSmgkxXuS4Hg6L
	 4HiEKxSl3gdTymWGVjhg9QVZblukDlIf2ngLT0M/VNtP9AjM/QuvnuC7DpS8ErsWsi3l8
	 Awtin/keazLWE81gpn5Q8jdt2DUAXQYT1l+H8VCCoUbg2b7a8RbRe51xGNi1zYbquAm08
	 CDW7Pq4VX4PJ8FPxiMoslOKTkZX46BA7FfAKBI35QGQ79yRMHc9vl93fxF3b8dv0APQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w9vYW6qn;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C53B606A337
	for <linux-samsung-soc@vger.kernel.org>; Wed, 23 Dec 2026 16:31:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C53B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w9vYW6qn
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-86658ca4d68so1318984a34.3
        for <linux-samsung-soc@vger.kernel.org>; Wed, 23 Dec 2026 08:31:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798043471; x=1798648271; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2uMI/2VngWXidm/4Yu4kIGWhFUz9TN5v/gz8LjK5KKY=;
        b=w9vYW6qnv9fBQVt0cReuEfALFZZzk+OzPbESQ8uB4ZKXQ+TERsj6W03a4HDf9n47MD
         6Qy2vJn+jNQsdulhp3MRZH9e4SCd10hooNeNjfZ215mH1lTtNcfwqkFhPnUn0GKH/eoo
         IYeq8KEoX2DLtM4GeXU+3Jis/lnlfrYnFXuQv+7lRyuDvDvtFndGLjnpmUZ+Iq+HArme
         nEcSyd9e22cIBV2q6M6Pjl404dEhvRT1lIZMStTU0VpCExxMMalUDkxp0wMtwH3R53ky
         PYRmjW3+DUeYfvHVm/gFdi6O2NCSNUkMA9M4BkhFDfkcDU5inctBaDDqOv6ffHtYKK9h
         luVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798043471; x=1798648271;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2uMI/2VngWXidm/4Yu4kIGWhFUz9TN5v/gz8LjK5KKY=;
        b=u7Mtcwl7m0Y+/B8QJ3LnWsQLdi78xwln/GwPbsse3g0Ah7RBxWXORQnYx3m3Va+1wk
         vVQ4x3VNunUuO83Q6sAXoDUON4LS+kxEZGzKiBJCGDJZywPsJEjIhfrwD6VIqS+FSyl9
         4+g6iaLzpVH4rHqMfRYDr3PD8ZgiyRMdTYMwfdosrtuC42UB3beIJMH/O1B9UyxlXKnm
         WS2+AXJwRxmgyw3Wjqfcz+8YYnAMsncMEkO4bHp1f5RyYYu640JYDhHH3/2y+VRMR6Td
         n1r/5qhC52wXpDrt+OZ6I3xnxZA34efL6xj7B8vr0iOJILfRf/Fa9ZBxtEAXNie7lkCm
         4n4A==
X-Forwarded-Encrypted: i=1; AL+hErFa5spBBMuT2m75y9V1Jg+6wjBwKemR7oMQDdZIuQvpSWti8Jgw/MXnuXtjV05Mvqw2m4Ba43RqH3dlpyaBPV5uug==@vger.kernel.org
X-Gm-Message-State: AB4q+uGlUnsx2af9pthiO//aNyO9A9Q8fKbMZiqrSt6XPA3bX6F75Ojf
	8TbZ6oLuYw+tOCZiPC+8fx9g6QtA/ZNg7eMtv7NwqYFNg1FImlRJmWIL
X-Gm-Gg: AZFdTZf4MUQl35zbHmWAB1kqBUAHQqUqpX+/dPClR97/ZnO2u6BT9deotlr8kWWV8n4
	cf8gD3HSAmLUhAChVBpXTNbRE+awwjrI/okVCuhU51F6CYTfnOOYcpmnCuTPM0pi41sxdsvsHLN
	sBxucMXSmnN/uUizzmhLrV+bATj+3PsJxHt7VcXHHStWPw654vHj2FetacMJtVXazcXHQxY6lSY
	p/n0LYXyjE1rxpVLDvNtyO77qLZfD7ltLicAq9PLVt3xvlPGA14dpUTOjuEf28AhcrkCEVkNp0M
	nVC/thcwVmOZ9iwULuwS4X5PLeMQSJGECmn6eYCB1ImbWJ+pl9xP/xE5BE2zUibJsO/LJpv+7I+
	4Oy7VI9mhu74RPeoxQgO5djIqfCBcH2OhgB47othvWJLxr337dTLkrmXJbLr93G2EWOrcASUWCm
	/2II1yyJ9xfalAAQLFkfsFZ0xmbHlUGRJoZcgLVdh6Vn1Fp1qM34MRLJKxLvuqHW0El8vcEo+wh
	f5iqfXlWiSZkxssv+QiRCaA8Z9ioNP+QYZ15xeIfu7B2CFmlJUcP6GlDZL/j+qqQAbKsppwhco+
	m/i68+0KByq2W5bTfNp2HMACz5bqhtC/Hh17ZVoG8ZFv2gB68lG1haIdHrI2jIqI+Ocfbnpz3Jt
	OtceWryIPqEUZd7XXAkEhIYFWDIYZtz/x45HPSk7rrF28Nzh5PFOGFkQh6u3C
X-Received: by 2002:a05:6830:2549:b0:866:26ce:eff1 with SMTP id 46e09a7af769-86683fee3f5mr4930049a34.8.1798043471037;
        Wed, 23 Dec 2026 08:31:11 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab7besm14525555a34.5.2026.12.23.08.31.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:31:10 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Inki Dae <inki.dae@samsung.com>,
	Seung-Woo Kim <sw0312.kim@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Joonyoung Shim <jy0922.shim@samsung.com>,
	Gustavo Padovan <gustavo.padovan@collabora.co.uk>
Cc: Alim Akhtar <alim.akhtar@samsung.com>,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/exynos: fimd: Check vblank support in IRQ handling
Date: Wed, 23 Dec 2026 16:31:07 +0000
Message-ID: <20261223163107.3461293-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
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

fimd_bind() sets ctx->drm_dev before it creates ctx->crtc, and
exynos_drm_bind() calls drm_vblank_init() only after all components are
bound. fimd_irq_handler() checks only ctx->drm_dev before it calls
drm_crtc_handle_vblank(&ctx->crtc->base), so a frame interrupt that
arrives during bind, for example because the bootloader left the display
running, dereferences a NULL crtc.

Only call drm_crtc_handle_vblank() once vblank support is initialized,
which also implies the crtc exists. Commit b846350aa272 ("drm/exynos:
exynos7_drm_decon: add vblank check in IRQ handling") did the same for
DECON. Unlike there, the wake-up of wait_vsync_queue stays outside the
check, because fimd_clear_channels() waits for it during bind.

This was found with a static analysis script. The hit was then checked
by an AI code review agent, and I confirmed it by reading the code.

Reproduced in QEMU on x86_64 (COMPILE_TEST) with a test module that
keeps the registers in RAM and raises the interrupt while fimd_bind()
runs: without this patch the handler oopses with a NULL pointer
dereference in drm_crtc_handle_vblank(), with it the bind completes.

Fixes: eafd540aeaae ("drm/exynos: use KMS version of DRM vblanks functions")
Cc: stable@vger.kernel.org
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/gpu/drm/exynos/exynos_drm_fimd.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

The fix, this changelog and the test code were drafted with an AI coding
assistant; I reviewed the analysis and the change before sending.

diff --git a/drivers/gpu/drm/exynos/exynos_drm_fimd.c b/drivers/gpu/drm/exynos/exynos_drm_fimd.c
index 1c78a3a0efab..5ba1998cff68 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_fimd.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_fimd.c
@@ -1097,7 +1097,8 @@ static irqreturn_t fimd_irq_handler(int irq, void *dev_id)
 	if (!ctx->drm_dev)
 		goto out;
 
-	if (!ctx->i80_if)
+	/* crtc and vblank are not set up yet while fimd_bind() runs */
+	if (!ctx->i80_if && drm_dev_has_vblank(ctx->drm_dev))
 		drm_crtc_handle_vblank(&ctx->crtc->base);
 
 	if (ctx->i80_if) {

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

