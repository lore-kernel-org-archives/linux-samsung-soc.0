Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075877;
	b=D+YpjAziHwcDUhlAlTSL/cxpcCZG2iCMAysHwGNmurdqeVzwlxE1k91/2wHOT8YemtbJ
	 sFBpBIEysowtC+2Or7IiqXRdfjK5zvskfSYZCAKN4UIYxAsH9u1ay60bOO9fHxVo4yfWE
	 WCQD4QyNixKLG2oh/NPec4MFY1fI0gYJviGW7okWoiORqCLskZBH21RN4NPBm7lacYLnb
	 vOPNoUxQNi6a8UwEuXIMeXRwaeOU6PpljNTPSyzF4DjwxS/X65RdPM1iVuLdT2iOBIaoK
	 YtlHmRnYwkVTELEVbUygg4PMjKkCoZVxNiNKoe3NF9nfCXs5myX4TE/RLrtUZFjOFAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K52UFawL49TJMbGFsQWEgaDQVLKwwGjJdf8dx6K8kP4=;
	b=UxB9UWRYIJjNjLMHEGH0SQj443CO0Bbc/esei6s9qjxWYtZj1cYPWZEGEvBrI7kPGev2
	 +H1+qLB7acmzxlEucoHg65ouGLCROyRU+M06/4ggMaIZh3D1a0kzEH3hyxnDwFuFI1bYl
	 A/oTW9IkkG5d4Zg+YdUA06n2Jskpd/ue0qc45qlZXDNf/dDbOCjUDwW4Cv+f3Z7Pzoh54
	 rYTqI/cnDCWEPdoMSnwK10eDO737eTSz9c4hMgTGKNgHb7+1Thj9QHpdxmHY6RYZcAFXl
	 eghJiPku+CBQpPr2Yct5cesyqsGHEz8Z+ifPHTyOB0RuVKNSOhEZu5UMnDwoXAq/yRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YrY6IK8+;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2880F606A33C
	for <linux-samsung-soc@vger.kernel.org>; Thu, 24 Dec 2026 01:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2880F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YrY6IK8+
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-86448194350so1413429a34.0
        for <linux-samsung-soc@vger.kernel.org>; Wed, 23 Dec 2026 17:31:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075876; x=1798680676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K52UFawL49TJMbGFsQWEgaDQVLKwwGjJdf8dx6K8kP4=;
        b=YrY6IK8+bkoVPCXzEw5fseyTMx3N3WpxxUm4GrjIVzW47vhbci3eyUjEb1lIz/ZOup
         PTQafqpEp2/z2PXRnbBRBHJJOeAaGC7GY6PzhKx5UNitAtRVzwuzJsSvzFw+PRpmaeFS
         7YLSfMEYQ5I+k8eU11Xt2RvF/d5mEiRqLNhg6CoYblrX/IbbDPH8/HWNH2K1/2Qp+5cI
         hTkfp8VM1jLfMYb7bL/HuHcf0UPKZKYuCeXJyuPqOotsqXYFruHh3KFekwngbTjSh4fs
         9a/0M5pmxvznSANw7XEO24TgAonM4LUK46i4sWFRZx/GzhZwe7XNyCnMfQq4Ixevxi5p
         T1/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075876; x=1798680676;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K52UFawL49TJMbGFsQWEgaDQVLKwwGjJdf8dx6K8kP4=;
        b=wOvMRrdH/bgRGvhonD+VLwysuLMX/y0eQhe2AxP6HzUU3bczb60B/OQZThty1QcP3+
         a8ZYoLcAwEktEXskOMImn5oh7xR9OATa+Hv5vYZxXBMw7m3LzJxYu5aEWxaeXKgRKL+X
         FlDFGpa66ubKBhVXP0PwzXfIDfFD2kFeiHvMNvk2XbhxU3Oys5rmAuKFY+9s+n8Ty/Em
         fO7/n4GT534WMB/ACkHAQbgQ5VQOUAIMG0ac9/EWRvwJPYuN7UT65ErjYU17mOQbnp0V
         1o4iiH61Tm0X5uutXljOi490ErTLisnNNeozolvXzPJYFZoRO3lXcw74C3xXDZ0ucpAK
         avaw==
X-Forwarded-Encrypted: i=1; AL+hErG1WKM/dTIdrYvhpNxEhkVnfWq55+EfSjF1gdOjv2s28zO0gWyOCmLQ5Tju/WstIXSbMzTNveJyt5KPhk9ly9vo9g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGoC5c8E+yTh+BbJMcE2vIEP8nebDOnUcBWK55oyQfSDYE29Lke
	jDiqiYmyoPZFA5tZYdDAdTBXAeocK/JmzHe7d9UjIw3JF8FvIdcS48teS4OJFQ==
X-Gm-Gg: AZFdTZdxrSwgc9HF3qXpCZGj7zB8w624H7FlhEwfQUlNdRhEyM74WvksmkgKSgSj3s5
	402QcBhI2g3VZFp/sPIwZjztkI0IvShq8H4SltYmKCZ5deG3lR78nBQOljK/kCUOKFdz2GtZ//P
	7Chh44RENRuz25QIWFSP4T79nY8cZGb5GJD/ltNQEtSZ9mG2AGY/9I98LkCisN1ZJjrol3HYr7P
	F1uHnpBQeSDgKNQN7J63xhtwwDOH9BaP08VR7HOO57Lr9xolFyo6Rrj5i2gnHROOg1M0S2AHCNc
	PXpn9nrUOQoyVD9GTFNcoo9Yu7E8nzyPliGpJTImLnQ2hEqyXJR6vMoF0zuCSqhbR2xWrjfdk12
	x7mwc5/GbsAejqDl1244rH9APC0yIimuW2eGC5TXPwYitaFcIN5Gz0tPted233MTZW+dnL+uKHD
	8fW+TmceBorapoEh4Oum3ucXn4I/p0KZoZHSaHhUUKXOxxS2X9+SneeFWuGCWY8plZPipekOVYI
	HlwXwQGGS0ntsF1jVwjzFCPu5Sc2XsBmeCgTnKhbt1GIZjN+fXccAQq3g0iUo8IkFY9mjZvQb7n
	wEePTKhsMeDzUzShtzvNye+J+ze3sIZCR06O5PrxguKb/TliZeDG1ZaVuuYo2BD2VcrgyIVp7uU
	9jrCJfnO3dO1J9k4/fv4BLQ8LXqQ1ZsqGW9hXm3zNmRzV2AF003Trm6dYVGeTmTo9CVSnmC0iW3
	HTPbZZG9H7dSCQ
X-Received: by 2002:a05:6830:3e04:b0:866:73e8:f747 with SMTP id 46e09a7af769-8668400fc39mr7899333a34.16.1798075876105;
        Wed, 23 Dec 2026 17:31:16 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:15 -0800 (PST)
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
Subject: [PATCH 01/12] clocksource/drivers/exynos_mct: Put the tick clock after reading its rate
Date: Thu, 24 Dec 2026 01:30:17 +0000
Message-ID: <20261224013057.3518964-15-oss.patchbox@gmail.com>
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

exynos4_timer_resources() gets the "fin_pll" clock only to read its rate
and never puts it again.

Put it once the rate is known.

Fixes: 415ac2e240f7 ("clocksource: mct: use fin_pll clock as the tick clock source for mct")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/exynos_mct.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clocksource/exynos_mct.c b/drivers/clocksource/exynos_mct.c
index da09f467a6bb..659629d5b584 100644
--- a/drivers/clocksource/exynos_mct.c
+++ b/drivers/clocksource/exynos_mct.c
@@ -518,6 +518,7 @@ static int __init exynos4_timer_resources(struct device_node *np)
 	if (IS_ERR(tick_clk))
 		panic("%s: unable to determine tick clock rate\n", __func__);
 	clk_rate = clk_get_rate(tick_clk);
+	clk_put(tick_clk);
 
 	mct_clk = of_clk_get_by_name(np, "mct");
 	if (IS_ERR(mct_clk))
-- 
2.56.1

