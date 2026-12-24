Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075896;
	b=WLIn1iVXoJmIuHXawOP1S391OTe/+SC6Z0vVZk/8Qf0Ra5ciagvKJLTjhUCyYxL5xlJW
	 RMCnaTSimCJidipp0QjszzdYNFCgiq4RT7Jz5Zs0af7vD3UAklCTKrcGtjv82IR+0+hOy
	 sSWhnSIDc62fZWNopWGQEJ467BaIs3URUOg9Lql1pZi19RTBRvqsAmm8M8sylc4bEb1Bb
	 MaZ8Olc+PswVGIUTRFLemESOXk49h2brH3s7a7vK1n9EilLi5E0L3w8OLdf/P7fPeSUcm
	 zDWBzZXf7TcVYpGXyfC4In19rnEH+Q8vO/OmfXZTYqebn2NDTLNx5J9zW4M5pGzL/+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/9zYfrDMyHO+QjS5ZY9MMqB+06g2D9a1hyfG6rqJDtI=;
	b=FZQ3txp2CXBVRtOdspA07CEdymEBiVMmqWjTvImkCoH18oqXBSdfWSI+SmrZrA1ChY0/
	 RfuYm7z34IdzoYG26fj2X6YAB+JwXu1QBsa7rYivyFJ82CBfa/jURzCfD+YgYaOCx1oZ0
	 dCVcaz6slRurXFFJpcFcP0S6pRqlz1BVU69Sq0vj+0rQKOfeesNXfYDZ01qABhHGmAcz0
	 eRH7E9k8DaNb3xS0OxjkdbrerSilJIw39zaUvtUwO34BSK+bDv0tV7f5MJzM4JPCzgqCo
	 XJtzCQTgwTDwvUeR2+NDhsNYMT4o+xGk3xul7EMlfVKpJnwHtq48GXpA6VpGVAsTO4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTG9QwdC;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EBAF606A33F
	for <linux-samsung-soc@vger.kernel.org>; Thu, 24 Dec 2026 01:31:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EBAF606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTG9QwdC
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-732d3364b75so1367069eaf.3
        for <linux-samsung-soc@vger.kernel.org>; Wed, 23 Dec 2026 17:31:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075895; x=1798680695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/9zYfrDMyHO+QjS5ZY9MMqB+06g2D9a1hyfG6rqJDtI=;
        b=UTG9QwdCNU6PXJwm2Fa7BO5atcRaQWgM8Ztb3ct5FfSm4G3fKGWC2cVgvisiUg1C9o
         H4etn+29VVnDh4oCi9/nszfHUC+1Lpahr4WOFAqrAw2tjeUtVuPJBD/TOs7EITe0EjD5
         o5J3Xk8v+sd9DbaVX2CwaQ5buubUQfB5AUXV6aSz0f3RSaw1EC7e0JTsDhtPxep300tr
         0FutbwpmTYdD3KSdxGbQp38tGt0REM4n9j6ZecKwLC+VcwCZWnkMi3S/nDbwnn7efX76
         VLvU/Ri4oKPd7eGvIob+DsDYkUaEi/x18msKx7X3uBT6I/Ak5OFWf3QyKyqGMiYp/jDg
         Ua/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075895; x=1798680695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/9zYfrDMyHO+QjS5ZY9MMqB+06g2D9a1hyfG6rqJDtI=;
        b=2Zv8WMSWRO8jmNM8ClGx972tzeU6HhUQNXXRTgvE+cfhiFY4yIbd40KDH4tC7yjGrG
         syIPMOIT3fppV/j9oyLdmrKiBatSeg9ba2rnjQtqm71xsxXoUgoIdyxIUEyHbQEJbp6m
         finx/PBvZfjGw/Epq06+DbWWorK6PvRo6uElWTcMgk+ZmL0ohVzHYjtLfMAOuEjWc4OI
         TEnHY3BvEd9X8yrK4YTEwsuaJtZua3v6bvgfYwAS9eAGfGFrIaD7GcoGhK4Zbn3xI1lO
         ZkbJovDCoeGlKeqN6vgO6ggg/HPo67Zz2j2OXj2ayBruBXiXliJWSR01Kr+7iXlKSIvf
         +CVw==
X-Forwarded-Encrypted: i=1; AL+hErGMKSFt13MbR9Y1WdQFfz07oj85rrNDsvLEvjxe4xHKH0/9BQgM8vCMeVI0JcNneLLT4/a6NtamzSJKLc37PizHog==@vger.kernel.org
X-Gm-Message-State: AB4q+uE2x291+dAs7ops7/L4ZPN99QAUjTc9T/bo8txGQioUREUhXrLd
	mG23GXFPCyVq7FLc0nkX7CFZw5ejN1/Qwsj967/RibQJB/7k3ifuBiw+
X-Gm-Gg: AZFdTZdj8k5guHJvfQorEdg/6WstvaZx5R2EDW0N5I28MlzB7QGA9JVlml9KLjgV5Ty
	4IGoNyFSvTjDbFbM2yI8so2bnFdy7+MakWgQ405+mLrHbjSkRmX1tGExHkcB1byjxyRfae+MR3O
	JdZtk/+ovFlUZaK8VlfkMgXf1bozvjZspyvzSn9767QsvoGpP4HJtWCsJzep+HeLtToA23eeZoB
	VVLB76Xx3bdum41yaF7AXsRXo16qtlh8QV0Wq/yiq7wjgxPYVKcjQpT+/ilk70n6t7TfFmosJei
	Or51gj9PcRgjGPIZDQUpGZGo8n6ahnxB3xGNTq0DTOkpTYIDzp7V2OH9BdbMgsvqmUWCHOcV0Bx
	5WXedvBAmw5uvWmVscwqCt1kiHa8Mwfn37hAHJtSm5sMzXPYSa/ArYyeLPlwUKHKIXr0D0TMb1E
	ILPuKFiJp35MyV/BSjcAsqb5KFw9DDb/KwmYj7DrJUNaiztPCO3aFx4ZQW7BLypu440gjEvRxIo
	ZRTq2guC2/nIeH+JbKTReLp0GfFUNXKjqAQf1oo24p9Gr5yHnibVqHXvVlAE6us9csvkioHZVeG
	xz5wvgmFmZnqkpIDm/tIy52RTdLDaqWUxYLONfRUwHnPW9i4AonYsu9U9KC/GqsPRmfBKKT4IgT
	5bWAkV5fK/OFrUW6SoLxr9le0b5ltSOASON89ugdYYQyUaF1rMHW7Vyh3X2A9ut0YsY3ESYyjIU
	YR/wdgvDSGH5wX
X-Received: by 2002:a05:6820:1391:b0:71a:e389:9270 with SMTP id 006d021491bc7-73ac82668b5mr5599096eaf.79.1798075895444;
        Wed, 23 Dec 2026 17:31:35 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:34 -0800 (PST)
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
Subject: [PATCH 10/12] clocksource/drivers/timer-ti-dm: Release the systimer clocks on errors
Date: Thu, 24 Dec 2026 01:30:26 +0000
Message-ID: <20261224013057.3518964-24-oss.patchbox@gmail.com>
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

dmtimer_systimer_init_clock() does not put the clock when it cannot be
enabled or has no rate. When this happens for the interface clock,
dmtimer_systimer_setup() also returns with the functional clock enabled
and referenced.

Release both.

Fixes: 52762fbd1c47 ("clocksource/drivers/timer-ti-dm: Add clockevent and clocksource support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-ti-dm-systimer.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/clocksource/timer-ti-dm-systimer.c b/drivers/clocksource/timer-ti-dm-systimer.c
index 3804c1234522..185e97d141dc 100644
--- a/drivers/clocksource/timer-ti-dm-systimer.c
+++ b/drivers/clocksource/timer-ti-dm-systimer.c
@@ -340,12 +340,13 @@ static int __init dmtimer_systimer_init_clock(struct dmtimer_systimer *t,
 
 	error = clk_prepare_enable(clock);
 	if (error)
-		return error;
+		goto err_put;
 
 	r = clk_get_rate(clock);
 	if (!r) {
 		clk_disable_unprepare(clock);
-		return -ENODEV;
+		error = -ENODEV;
+		goto err_put;
 	}
 
 	if (is_ick)
@@ -356,6 +357,11 @@ static int __init dmtimer_systimer_init_clock(struct dmtimer_systimer *t,
 	*rate = r;
 
 	return 0;
+
+err_put:
+	clk_put(clock);
+
+	return error;
 }
 
 static int __init dmtimer_systimer_setup(struct device_node *np,
@@ -390,7 +396,7 @@ static int __init dmtimer_systimer_setup(struct device_node *np,
 
 	error = dmtimer_systimer_init_clock(t, np->parent, "ick", &rate);
 	if (error)
-		goto err_unmap;
+		goto err_fck;
 
 	if (dmtimer_systimer_revision1(t)) {
 		t->irq_stat = OMAP_TIMER_V1_STAT_OFFSET;
@@ -418,6 +424,9 @@ static int __init dmtimer_systimer_setup(struct device_node *np,
 
 	return 0;
 
+err_fck:
+	clk_disable_unprepare(t->fck);
+	clk_put(t->fck);
 err_unmap:
 	iounmap(t->base);
 
-- 
2.56.1

