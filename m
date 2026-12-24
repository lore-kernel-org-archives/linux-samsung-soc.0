Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075898;
	b=XO1e9G5TF0DK2EGup2Ce1GW5yADEI3MOMZwP6zzIJKLuoHgTp2nFfwUIe5B992TQLfy1
	 mTa7md+Slouowqjrz8aNkkbvSlpeGUmx5RtmiTmFmj/9fhknE9tK6uhzyYv+bmYdVjzKf
	 TSmYiLbIhWgIfgW3SLEbawAV7m4EUmkRJSAwHaS/2bxLG/+6lNff7bzoekSlgZLlN6UGw
	 dMIg1lzA0mbTXRgDAXfucSM/Oa5ZUVnqp9HU9bdWhT6gTJwLvvlaft8nhWnz73bZJyHt+
	 uVAPq3UYV6nEh49LMbrZHBu352faMrFB3MY11euZ7UtNRcuy2kVzNvDUvhkWd9tCFVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rQDJAnZSeUc8jNe8R5Tq/BLNJ/IFKJHIWELYMWADeQo=;
	b=sz7v2+Xdv//4b5qSYsPgUkRb6lmB0InX6etXnP2owx48DYLuEHyXyXxtIHY04HI6ucKz
	 LEbFkntH95YF1I8M6HFTJmZoSruLlEobmCNAWgjsqmnbh0LKn3uVL37KQWg/Hz/UrjG79
	 q/TirsvUrVy4UPzxwDJW8xgoSLYv6rHX3Akc0EnqQWojCFaaNKioRUaM300HKepkVzAF5
	 4V5uPNAvSQj7FG7iiE16HgbZac3J+Pc+KybVRwdclUAZiG/kmb2nuyDnXwy8RIX9iRiFO
	 GADNeXgCJ38Z/wfmaM3sewpOdjlRAd6p6uLiyr0MHY1W5xNM3CP9i6W0q8paExMp3uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IUtrCX6+;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43FE2606A687
	for <linux-samsung-soc@vger.kernel.org>; Thu, 24 Dec 2026 01:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43FE2606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IUtrCX6+
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-86658ca4d68so1581008a34.3
        for <linux-samsung-soc@vger.kernel.org>; Wed, 23 Dec 2026 17:31:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075897; x=1798680697; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rQDJAnZSeUc8jNe8R5Tq/BLNJ/IFKJHIWELYMWADeQo=;
        b=IUtrCX6+WJRs7HU1SnYtF6E4mr+X8sPWa9yxvO0f1WW5BT9SfddRVZT4TYNg8ZpG7G
         pPSSnPS3gBsb9Hcxw4lubRqWJSzt3Htzg22J11mzv6rrD4eV4vcHe3GVpfgVP9PPVdMw
         ht8etVchIy3U133SNBE0lwtarKX2/tP6HC5BXstR0iteuUPfknJtJpp/spasNznAGAM9
         Dh64M1LyJp/J1mSnZo8nifRIT5SdVN/6PZcmeawMdzDJROEC/ZFBZJOm83yG8uMwVvoI
         ogdQbZI8JjQpJsOmkAvw7rXxpB+TXlCv7KCz1bzOSi8sYysBfYe3rW4ulvKb6K0p5MX5
         JdzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075897; x=1798680697;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rQDJAnZSeUc8jNe8R5Tq/BLNJ/IFKJHIWELYMWADeQo=;
        b=iTDRus0A4gaI0nD6RZ5efVUkcBexc4U3+tRdzP1zSBSHTUIzK90jtZk6GB5d/HPtJO
         +COOgklM8Zkj5Qfq+LJ6mLXGP6bFEAmGRlh0RqRNMZQwmIilKbkqpqp6ZPG1iR4xapmL
         B1sUKtrk6hE2Y8KJefvGH3Yjg4vommu/l/iNkBTUVMNA24ChknKSq3Q82bT1juNuC27C
         P4yMzfc0i3hQRjJuakjy07DT9V5vmnDT/FlDD2DIKUHxJkCH9XuTWth+hSpok46G0M1k
         3kd3DhwzSOtbVMSvKBVGOOigatiUAhVI18xXf3+7Lci+39gTgbVeuzGEUkz6FIgaS7IC
         3OOw==
X-Forwarded-Encrypted: i=1; AL+hErEDS+h8ZGqTfrxEJZAzTp5M+MLKxgl2Ui0d1Exl+4BPGthZujyR8MEjuP8rrZLWHeFD8gpBHyetuQc/d6ZTnlbreA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE2++/VJ9EyjZPxCh/5uani/HKFmvWE8wHP5uIkmVfJq02+R28x
	hCIj0xhZEmQjuc2kfDMKiu1a9VMTYPrxvgXdBjMVbJUuJk7Ty1PtXz8Y
X-Gm-Gg: AZFdTZfkTEKX9Z40V1n1Rn9dz9f2BZSgvjJkQp+VnQ414sFMJAzO3+FxhbxnWRbVEBZ
	AIfmo7bWdGB5Z8BZhdLxwHW60SSssH7Zwr+wHjO7vLWrNmAaC3nhYiM9mlmZCc/7PrHlMnNF29F
	cAwAPcFOIhttXs9HegrUm3UWquipp/rDacn//SbYeCYxaEa2Fk5O9lNvQmQtEmqh2+gU41TV1D9
	PGL/OicIdW+WPzCrN4NxdOFcLM+kDG0TGj7gyQ62jyKASVwtrgq4EKLbWJ4pKiaYkYR1WwPmZUO
	pFI26UWwFdfgg/i1mik6Kx7K+yfmVrUNj2t635vlGy0Ql/4hYVqwKYFrAenDAYxwb5hb6uCymM8
	XM/zTQhGdZZXBzkJKhTyeuGyARaSwlHJc/e/OXruI3gIHcbtn5mUF8CM1Cg+EVpupKpqsKzEpBn
	H5aUl2lOFiVuzYeXuN/BngL8u2DiChwCA+98KGlykK8U5Md15GIYNWhIYAXkmHjYoeEswiWW4hZ
	gP10WVbEEFSrAEiV5mhzmhxLh/M6KesLs6GX/ORMjdfZ7BD7AKS0bK/PCGax/ZMFW0kVg5fQU7M
	YQGC+qFiuhk1zt016QgAVrW1GSjG8xY9shkxtbXo7yc326+OQAcgYd3R86ExV6r9IiOA4d1DPK0
	SSSm1WWTedGMrGVp6VTBgK8gBz8UvUSLLYs2P6jgfJJy4tJwRtfuQuUZTPM0kf2EOt7mb49RVoK
	UNuNlvLkZxoTQN
X-Received: by 2002:a05:6830:a19b:10b0:866:74b8:d47e with SMTP id 46e09a7af769-86684081264mr4592492a34.30.1798075897304;
        Wed, 23 Dec 2026 17:31:37 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:36 -0800 (PST)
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
Subject: [PATCH 11/12] clocksource/drivers/arc_timer: Put a clock that cannot be enabled
Date: Thu, 24 Dec 2026 01:30:27 +0000
Message-ID: <20261224013057.3518964-25-oss.patchbox@gmail.com>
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

arc_get_timer_clk() gets the clock of the timer and returns without
putting it when it cannot be enabled.

Put it on this path.

Fixes: 77c8d0d6b3f4 ("ARC: clockevent: DT based probe")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/arc_timer.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clocksource/arc_timer.c b/drivers/clocksource/arc_timer.c
index cb18524cc13d..1f0e359f948a 100644
--- a/drivers/clocksource/arc_timer.c
+++ b/drivers/clocksource/arc_timer.c
@@ -43,6 +43,7 @@ static int noinline arc_get_timer_clk(struct device_node *node)
 	ret = clk_prepare_enable(clk);
 	if (ret) {
 		pr_err("Couldn't enable parent clk\n");
+		clk_put(clk);
 		return ret;
 	}
 
-- 
2.56.1

