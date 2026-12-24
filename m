Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075881;
	b=BpRp9fmOz33WN26odRzYmjLY5xb1jK1devl7mK5RqU4fkcbkx54lsWpc53f+Fh360XY+
	 gOUffHyOtTKSJ58laI4NaZZn/VPcvcnEh/OGJzT/BscijZoZaOw7ZfZawjxIxL63VliHb
	 hG+1BNhcyGwwi9a5WfEXm0mJjYxo5yFvNn2rz2q355Xom044Znd2NPo9VZyJ9s6pFTThD
	 jwf+q2HrI3Ct0PXrAApjS6rfUaF2lbAXr9RHrXOw2dgBBj7xlwugItqvIZN84JQLCENwn
	 Hv+X/RoUAdPBJidBex5vATXw6NMwL8TTm+vnyaDzQOiaGUPyAMqvl2Bk7XR7hXG5z/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TmKsfjz409+Lw5ooI6ke/tONxbRGHoBxE59EnvZiq0A=;
	b=ezkN1Y/1WkatPbJPp9RYiotzj9tRmQpD8qnwjzXW5VzCEf+oSD2JsR1KBuz0jHXYOwt3
	 P8pCisv6q9K5K7yUPOlQtlsJB5IDwZTsSdITJyfPTK7NMjvKvlW4neWfv76zx5Z6kfNcK
	 z6uejGnhPpQC5iHVmxWrnsdqle85LiIxRrBFQGb5iRiMNyFNtti4TPaeKG61GM69loOcq
	 a9n/Naj/teGD0VbA0yErDFXvD/IFcNWnyNLxzjQiYW31mSQkkefBGd5/RuA0oMtVbQ7u6
	 UbAqmZ7ZbtrutmECkiOWrmfrm/CJlf9j+VwVZnhDuJd7ntmeCnhvA5cV0GJe2jc4Scw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="So3fuix/";
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F6C4606A33A
	for <linux-samsung-soc@vger.kernel.org>; Thu, 24 Dec 2026 01:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F6C4606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=So3fuix/
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-86672d0af34so1044471a34.3
        for <linux-samsung-soc@vger.kernel.org>; Wed, 23 Dec 2026 17:31:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075879; x=1798680679; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TmKsfjz409+Lw5ooI6ke/tONxbRGHoBxE59EnvZiq0A=;
        b=So3fuix/Ufx0WnNKkzz3TX5apDQ5l3hB7QlPhUCR6d1SD8bE/ivdTP9VUU0o/K7dkF
         E4i4hiZ6+/aMY5iX2L1TxtHWji0dR5jk2gfTQqShPmpc8bP/g1Y5DweTmsHwKMF7+p5o
         7QPOYHD8Et1vBayVCxiwgL13oxPCPasRgQcZ9LcxC0m/FP6xsQQksnzoUmtT/a5OI953
         T+jXcZyi78n+fTSKreUFH8R/AcWiXznEftWWLBybsjActdPq3lj5B5kb0gw+oGPDpli4
         wYWOvjkDL7uCtx5FpDC0JLn5shyPG/bSDx+3Gv+q7N6Z5A1Rg8fWlgpnPN3WvJU4Y4NO
         gAww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075879; x=1798680679;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TmKsfjz409+Lw5ooI6ke/tONxbRGHoBxE59EnvZiq0A=;
        b=WkbkOVJeVtPEY6g2i4Tb7FCZAqbJ101TxK4LPaeIbOVB2qK8d/9pEkKLVpelTU/yxx
         B/c2/S4T6jgMpYWxsRC3FGt9K5Wf58eTtMxXV1HobPHVL5r+bmzunoHEX+uTKkZcU8Px
         uKsn541C1Sn5rtWxQfzpjxDcSDTjHspSupK18YAoBaATPEAslojoVTE/yn6aKP9ITeaz
         WoS86fZcXyDbNaGu6R+livYsuqxCtXk7ZSholKZgXJqC7I10dzkWtpGtR5sDOupMOGoA
         KQNs2ib9j1JDu+0yRM16ejVh8190sq9okMKPFfhocfAI9kQGi9eMkONG41JDf+0qNw59
         0ORg==
X-Forwarded-Encrypted: i=1; AL+hErE1B9ZqFmwFPN1qVoZNIIENA2RhAEO7VQyqeIkwyIcolfIgBRr2l1hQt3+fMB9e4Hdh+bhFTSxoINCpgbTF6r0vUQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEZCgCgXNvgRygrY1mzKblpXnckaCut8EzxmaIWyiv7sLl6ut1m
	3qUX50gp+9W3gDv8rWNwuycuwqy2wkgzh6KKazU4rK0Wb7Z9GEMs/i0t
X-Gm-Gg: AZFdTZdFWAvg6JGY2jz0Nb9puVkI7Rop4IXokEcMllzapaRw4JrhfDV7uI77XOBx+zn
	a5zCkshwDazMUm3hEwd2qQ4jN52UDPQV5PEdVW52JPbu44nhIP5EdqRrkI1dwwR6awHWqOhEmYm
	tSIrf1B2gvEMaLHh4zbuxaml1mOOT/SRw53zwx0KEOfoBkq8mf9a224xIs27gCK26Q7ivFZUQxd
	+0+3fwNkTkEF6oIidqy8VG/qIz5TIq95SucNfxig5ZXFth8Kxc84dAGAZ6mc/S32e+y4CTQc2aO
	GzTIwzA1D8DE9bckIYlOsw7bM0w+4cBiXzAKq4184ApFLduqi+qMhBoqcIlz6YODPzrLKnKW/Mf
	CXulK0ALNlfwjIxy4moX+8PWvA9jJXLozV2DkGI6GxaDb/KoDxwzyEjyLV6LdIv+UFxwU3MBM09
	pO6MWc1a4vpNaDjcZrrI+2kvUG3WX72Utv8OWuLrkr2/Jlc6ccGv/nar61gjfVlSZE3DFAeKi5g
	yxFS/KNDARygX04fypmjYagFNmNYk0jAWF/2PuT/Z1QpLFoZPrwbRBUjiL0EudgJReEC6uPXz8H
	4i6fjPtNS+5FZE2FpvtpjaupIv+pQCesFs8tva5NlNHu5vZv2oDRaVfTcFaxfCRqcWINqX2CdZl
	bedFcYsjFfO8h+RyiC5Db107qJbcNBOxCXO8M+pHvTdaIr+knD3IUdKItaBU9JVxczPBE9NyGcY
	NZwIrok7ll63eC
X-Received: by 2002:a05:6830:2b29:b0:865:c53f:2d1e with SMTP id 46e09a7af769-866840bed12mr5732247a34.26.1798075879317;
        Wed, 23 Dec 2026 17:31:19 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:18 -0800 (PST)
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
Subject: [PATCH 02/12] clocksource/drivers/timer-sp804: Release the clocks of unused timers
Date: Thu, 24 Dec 2026 01:30:18 +0000
Message-ID: <20261224013057.3518964-16-oss.patchbox@gmail.com>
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

Integrator/CP has three timers and the driver uses two. For the third one
integrator_cp_of_init() unmaps the registers but keeps the reference to
the clock. The same happens when a timer has no interrupt, here and in
sp804_of_init(). A failed clock lookup leaves the registers mapped.

Release both. When the clock cannot be enabled, sp804_get_clock_rate()
has already put it, so leave these paths alone.

Fixes: 870e2928cf33 ("ARM: integrator-cp: convert use CLKSRC_OF for timer init")
Fixes: 7a0eca712118 ("ARM: timer-sp: convert to use CLKSRC_OF init")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-sp804.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/clocksource/timer-sp804.c b/drivers/clocksource/timer-sp804.c
index d69858427359..b1790edef6b8 100644
--- a/drivers/clocksource/timer-sp804.c
+++ b/drivers/clocksource/timer-sp804.c
@@ -318,8 +318,12 @@ static int __init sp804_of_init(struct device_node *np, struct sp804_timer *time
 		clk2 = clk1;
 
 	irq = irq_of_parse_and_map(np, 0);
-	if (irq <= 0)
+	if (irq <= 0) {
+		if (clk2 != clk1)
+			clk_put(clk2);
+		clk_put(clk1);
 		goto err;
+	}
 
 	sp804_clkevt_init(timer, base);
 
@@ -383,14 +387,15 @@ static int __init integrator_cp_of_init(struct device_node *np)
 	clk = of_clk_get(np, 0);
 	if (IS_ERR(clk)) {
 		pr_err("Failed to get clock\n");
-		return PTR_ERR(clk);
+		ret = PTR_ERR(clk);
+		goto err;
 	}
 
 	/* Ensure timer is disabled */
 	writel(0, base + arm_sp804_timer.ctrl);
 
 	if (init_count == 2 || !of_device_is_available(np))
-		goto err;
+		goto err_put_clk;
 
 	sp804_clkevt_init(&arm_sp804_timer, base);
 
@@ -402,7 +407,7 @@ static int __init integrator_cp_of_init(struct device_node *np)
 	} else {
 		irq = irq_of_parse_and_map(np, 0);
 		if (irq <= 0)
-			goto err;
+			goto err_put_clk;
 
 		ret = sp804_clockevents_init(base, irq, clk, name);
 		if (ret)
@@ -411,6 +416,8 @@ static int __init integrator_cp_of_init(struct device_node *np)
 
 	init_count++;
 	return 0;
+err_put_clk:
+	clk_put(clk);
 err:
 	iounmap(base);
 	return ret;
-- 
2.56.1

