Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075893;
	b=Qqy0dEUOEhjIjTPxsXkB18hLAJSSeP2CLX/thevHDUQMkeg0weaOn1NSxGaeY8NV2CsW
	 Fxcwu9wsCrAa5mMD+kMJywHQWzibV3ToNjZ5/PXFDO7F594E0htve4mNeXelg5boJ0Jc0
	 F+NtCXEx6eZJBN9TuZ81iShEDSc1kZFcKinyVujOoaKJwXYsVJ9PcDUizv+3InyXzd6Ec
	 U6WJoHHqV4USMm7Eh4SH2Wm+tBbvekvM2epxd+SvZsVZETx93o4lkMNLRaF+Qd4KIRVim
	 8O2A+6xhfTZC1e1uYvUP6AelVm+7+G2SEhUcRJP+nn/g5vmmyfykxURjzBtZWCky57g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eBnmqSy1g/jh8ddp5Y67k1bNzXi2Q/uRAZSSK2r0duQ=;
	b=W+xvazOlIQtrJiDCcqW0pIra1/WCeXQpyT/dLgDb31sbXzjLTL7P7AZWRxShmW2ZBgB+
	 +mX6xk6pjA/AaRyF4NH/SpYXTKM/hz4gPEVfxhGNspVIoxpo5xRA7hnHc0Io3w5Av7xsS
	 RRW3JSIwndybJYCcC7w8Kir+fZGt8kArvDuojEdxJIy/szCxgTCcwISjw0w6heXJMSVo9
	 e5MYCpdhDhwWSoocFgPgy3fiacyM23lLgQba4Jv8RIUM9Fi5gNIDityRmO9wFLIAwkzIO
	 4FVrXCzWG+nCNHueaEUyaj6bkHYLqyqfUHCqyW0Kr7uMazu9o5bcWrubiWYacWXvfAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hGn6cgO6;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC52606A697
	for <linux-samsung-soc@vger.kernel.org>; Thu, 24 Dec 2026 01:31:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BC52606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hGn6cgO6
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-8668ee26fc7so1029924a34.3
        for <linux-samsung-soc@vger.kernel.org>; Wed, 23 Dec 2026 17:31:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075891; x=1798680691; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eBnmqSy1g/jh8ddp5Y67k1bNzXi2Q/uRAZSSK2r0duQ=;
        b=hGn6cgO6BO3Vib5Hsr/3vJMXtaMl/ZJQxUfu/Wc4eQ0nN2jV7Rqcv/Vt70NQjaRm0w
         W+VSmNJ1iLTkpF4MFk3DqXo1J10bv2jOXLvXxeFTIIodXqTrmVbjuX97ipBAK1w9ZnCE
         gd4pAdRMlgvGqi7V4k3NXlAHX4iJncuuX8lZRn8k5UIWSh/AlYRWs1TXSP/rM/S462X+
         BMKGoEw1zfgQiSCpG9a2a2zIo50j+bC6miJNzq0SAe/2RcP1RriDMCrv0/dP82e/kJO6
         RgvntV9JBwYZsbLb+8ncv3AKE+MIBFBO1p9M2pSLbSuLYdkFcnV76LWktmwTVqtkGUj7
         KCDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075891; x=1798680691;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eBnmqSy1g/jh8ddp5Y67k1bNzXi2Q/uRAZSSK2r0duQ=;
        b=i3eUFhY9oNfRrIrhCQ65Y1sl7f5+jORUD1bNqazo9ycanRxqodZL7XBsZhIozNuHEP
         d2fM87tLbAwSN6bbqgllt6YfAhrEyZc+jTO/w2LNqd6NblCLaRPSzyzDksgw09DiZ/P0
         Z9NXT4tedXVr4G9wHULrwUAlkdrjHO+Ezmwr7GHJ9vmkUQAnIQ/ywv0lo4InDsxkTdoN
         /ZkS9KzxRaX/I829/Af+yjbZGBhKxGgQVUo3cDLTwxEEfdOcPxnksNuq5/RtjXL6eA0z
         +JPSulC4K2B5aBoNV4WQuATbov+aim6CxyapDk1yOYU+RDIrixGUli75XSm0k6h9VCTI
         nxzQ==
X-Forwarded-Encrypted: i=1; AL+hErEJFAKJtGDk3DPj1q71IuXBSm2YK2xXzqg1dB2S5vyxYB+/Z095+Irx34DCJmkJuE4nD2U1D2WTY08KwfFfZesXsA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHg+dKX9KPXNhg697qcqdKC53zxCx91vvzQCuxQwG+879LTbC1c
	tIpZTNHToYwNA2VHlX0c6qFx8nbvBeJSOzr70W4GSbV0RYKiIS/ElwON
X-Gm-Gg: AZFdTZdEdiCVE6pQD65ArqgyjHO+YC1HuE6BPK8iju9ki6iNUb4Jdl2voV7RUnud0ba
	HfxkfP+WIetIyrNb5Io5QPDO1zGxx0bXY0kGA3LK/aCy5ZQtD9xVmN0UDCsUYaaY5ez4aVg5bjA
	KltN0VnwmDZ3c+9ItrXcp0tudJoCQuUMwE5UYE84pHI0hC58vV60hoi9KaTUnDDxxujmRrhFbbB
	/fByF7OiwNLuyLfA3Qbz8j8YXirxb+6+ExFYapaiSqkosXgX8RWLhjHUcNavghKn8hiBNs3fz+W
	VSJ8hz/AEmNC4TgV9LTvxs8Nx0byqCvV2WJOLxNPn0WGqg8OqFIRdtN9R/XFom/lX8yPitHsA/A
	BoEoBQjdQtAwGVhZ4KpHG4Z3HW2U2VuhfyEfk2VXIbr0SCSR4oN8Yj9hkzCwgjzg+sOUup3qFNM
	ZhbXZuqdMFo1ORpUvHAwIQDvGHqC2dj4TTX/i53/rFD3uzV2jkOf09Vl6OMPJqE2s9ce8+xefLN
	qd7UFD4xEeSvvKTwiunjkRFs4If5L/zWAPKYUWbetu6Crz5ELlt6uaqvQ3KR4Rd6jPBnzWA5VGr
	LhDpug4i8LmmqH2E/0/hKREg3UCV+xOTfvabjeNb0G2rLQgNIAHHCigKekL0VBuH/LJarbrX8ce
	XWU1fEH6JywBFoSTc/6ZLDgInvgtu7YpTdrYU1/RHlXKJUmi9kDwWCJ+qpMD4zKuKYzpcBZty1w
	+0np7GZXg3j7sD4PleI2pY8iJbOCmMlTfjTQ==
X-Received: by 2002:a05:6830:2707:b0:862:c685:84bf with SMTP id 46e09a7af769-86683efa73bmr6765099a34.4.1798075891641;
        Wed, 23 Dec 2026 17:31:31 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:31 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Linus Walleij <linusw@kernel.org>,
	Alexander Kochetkov <al.kochet@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Vineet Gupta <vgupta@kernel.org>,
	linux-snps-arc@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 08/12] clocksource/drivers/rockchip: Put the clocks on init errors
Date: Thu, 24 Dec 2026 01:30:24 +0000
Message-ID: <20261224013057.3518964-22-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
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

The error path of rk_timer_probe() and rk_timer_cleanup() disable the two
clocks of the timer but do not put them.

Put them as well.

Fixes: 468b8c4cf396 ("clockevents: rockchip: Add rockchip timer for rk3288")
Fixes: 5e0a39d0f727 ("clocksource/drivers/rockchip_timer: Implement clocksource timer")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-rockchip.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/clocksource/timer-rockchip.c b/drivers/clocksource/timer-rockchip.c
index 540a16667145..31adeeb13d74 100644
--- a/drivers/clocksource/timer-rockchip.c
+++ b/drivers/clocksource/timer-rockchip.c
@@ -153,7 +153,7 @@ rk_timer_probe(struct rk_timer *timer, struct device_node *np)
 	ret = clk_prepare_enable(pclk);
 	if (ret) {
 		pr_err("Failed to enable pclk for '%s'\n", TIMER_NAME);
-		goto out_unmap;
+		goto out_put_pclk;
 	}
 	timer->pclk = pclk;
 
@@ -167,7 +167,7 @@ rk_timer_probe(struct rk_timer *timer, struct device_node *np)
 	ret = clk_prepare_enable(timer_clk);
 	if (ret) {
 		pr_err("Failed to enable timer clock\n");
-		goto out_timer_clk;
+		goto out_put_timer_clk;
 	}
 	timer->clk = timer_clk;
 
@@ -187,8 +187,12 @@ rk_timer_probe(struct rk_timer *timer, struct device_node *np)
 
 out_irq:
 	clk_disable_unprepare(timer_clk);
+out_put_timer_clk:
+	clk_put(timer_clk);
 out_timer_clk:
 	clk_disable_unprepare(pclk);
+out_put_pclk:
+	clk_put(pclk);
 out_unmap:
 	iounmap(timer->base);
 
@@ -198,7 +202,9 @@ out_unmap:
 static void __init rk_timer_cleanup(struct rk_timer *timer)
 {
 	clk_disable_unprepare(timer->clk);
+	clk_put(timer->clk);
 	clk_disable_unprepare(timer->pclk);
+	clk_put(timer->pclk);
 	iounmap(timer->base);
 }
 
-- 
2.56.1

