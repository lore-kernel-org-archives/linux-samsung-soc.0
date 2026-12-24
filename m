Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075890;
	b=gWSQy1gbXNoAbyE/2nRxX3vEeq+1rdmKU0+WNu82stJV46k2eWiKKlMZsyy4uXW3kYN/
	 uE6jNThjFGlTXQhLaLnuCJwGHusZ/zS3VT4XcoT5H2kt2nk21PZp5OvlzdC2/Y4GzI8wi
	 0J3Rg4U23+v+YHMMO4GDQ5oDgTtutUruiiv5rse9MuODGxu6YV6mO0dTXrMGaj7w1VWAh
	 b9aMpdYOhcrUOechbDhO3eMkNRcdG1F2MNun5qKoIfxhRUJQXZryeQCi8dGqVWcEvP+4f
	 SyLMZjrgyVggdQ0caGCRuHt2jAgpasuIXS2NrpxB156rourB+aX06SMvcFgyWtVgeDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=seNSG1HZjOcYf1tsH4V2pEoZVeB/4ni9AHqFZ2owYSQ=;
	b=OffY7+Tgq9PVbtEZEm3syhI7m4HLNdc/MXxF7ZCmuBAzPIiPiPvkkkGO+FdSHprb02Hc
	 ADU2bOqr/ee30YRl/SM2ONIFIPzo+6JOnARPWMTLOfhGtDnX5LoH8/tOGwJEyDJaxvRpv
	 xAuMe/wb8WVH0KYiW9PvF3Io311okHnK6K6gkDGgqa0I7vDJHfCmNNRoD7YldKZTwW8vv
	 sX7TdR5x2pLnd3jFjKtrKgr1bl+9oUJ322wPcoyQ1kBwRyqiVbhdCDj8SUBkZ2xznMdof
	 ZnKVyejElArIXpzqCUyEU1aD/kx/9A7d7YkJqUFQBysbQlk8XWDY+msmWpatFSBHvQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a2Pn54Rh;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 883E7606A692
	for <linux-samsung-soc@vger.kernel.org>; Thu, 24 Dec 2026 01:31:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 883E7606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a2Pn54Rh
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-86621a2b4b8so1119519a34.1
        for <linux-samsung-soc@vger.kernel.org>; Wed, 23 Dec 2026 17:31:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075889; x=1798680689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=seNSG1HZjOcYf1tsH4V2pEoZVeB/4ni9AHqFZ2owYSQ=;
        b=a2Pn54RhB+xehiFcjRxU+CMzO3O2v/Qp6PTCyNYemjZgUFFzL3gdije8UX4YP74tYO
         7ewyHHmLodacpBUeP2mz8pofhyOkTbxqPsHRS/293hiYRtPpZKAOSXv1XmTdAQGF9Lss
         chsiXhs5hJVTFjShJcMO1DYpN9BamdlTSVQ2k1R+g6EvBZWoLToWatlSOeVTTUAfaN3x
         YNagwgRQ0qlRZO+uFYqiXZbQiDm7ScTKZnVL5o8z5u5DsdymJsA4oiEr/gLZmOc9PKrH
         vrp0wWerO6D3Z7QRXU4rdGQ6AXbkrPsfx36YP3mQbkKHav/iwqPPE593XOBIFFcHpbu3
         pMRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075889; x=1798680689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=seNSG1HZjOcYf1tsH4V2pEoZVeB/4ni9AHqFZ2owYSQ=;
        b=mCfxaAelyd/FgAZ8Bswj85CCzhuvUM5KN4jS/tp8LsFOlYSRbm16616wNkZrDvsG2b
         WWnCPG9CqMUp8OUPdKFooGpRz29bBUPd/0pHE3cpwChsWaocNQWhkq8QE4LBPyvrNacB
         uYG0j8k5jEj2DpipAhn9Oyhqb9a3uV8xEYZeHRmaQuikGvhTmhuUNLfO53OKJDJfmn1r
         Fpwa1RT9f+BG2YfmzKDYWFvaG/7H6Le95F/h/7IOSE1hmcIt6i7+4DvwFIF6pa/Y9rwD
         rWEk4uWOseIUZ4KcZ8QEUkv1kewr68ZwcioMlW/ASkQQzfJVk9nHtD9QOVlUTgJA9hcB
         unFQ==
X-Forwarded-Encrypted: i=1; AL+hErGnkDZIp6dcl27aon7wKHnOq3ZVcItVft285tE8Ajq/x7aVs+Y75TgZardm0prltCIOp3pXT8CQTrsXxPHpKDcc3w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHFjeQftIZ6ASdHIfGAs61/eicmpVQ08GDdxdQGE7CBFh8YZxQk
	ihAx5xW3HIUIi6uqvXWEBINB5nfpeKivH+Qd9xgwgHKCPC6VquaVW+y7x7nRKg==
X-Gm-Gg: AZFdTZc3qJQGn+xwU136R0szfNLvjwX67UttDnrmUO/h8nVOeple6uqyylGMViAihrb
	j4beQBTgaEcBwAA0gz7ekK+7eMJiYikhPEik6ZgwuBS6yZmcmDv6Y8DVA99m71fIviAIleqxRF0
	jC2aeqJ+rei8BTkNtl875p9GjwgwJRE7I6l/r7LSxgc+q/J1WlE4dk/G4Q773Xm9lan/H1AC8dz
	9Od2M2Kim3GttJqE9Omkr5t6ZTtYO9Noc4mgPCEsYueaHBA0eI/xnyw4Juf26o/TGEBP3+ISlO8
	rDEujdZ6um9k7Dc3G2lPo4t0DOueV4lQVW7Kf5yWocqODMWbljQ5jvCEeBdi2UfPv1eTAFePVSk
	t6b8C3V5SOK1JHMSVklvcmqibstEtFrCpUQ/7prFdBfNXu2ysiK/RrRRTsJQq0drQjnydMbc2Cj
	zFi5YlF+Qb3Rqus9d0ZFoXrImghb2dPwRcb/+00WPA9VllEO+Y8TaRYNj+IfvnxDPKsCdBhSO4u
	eqE7YdVw9S3Uh2wAnh9ik1ALyvOnRcvfxw6Mnj97ZvHD/Gu3a1dbpyMTLv3iO/+v8JkWqVXERWZ
	R13PQe5C3qLgfVwXf1Aj3QdSZshspDpXtGt09tTpvDsMyjvuf1UlOfjhlrZhVrdSL3zaUXRDuV8
	SRVRjXuAvio0POnM6ZexxethpH4eb/sCqNBBLXdYdbEd9WyAHAOnhO9AMmZBc9wu8IxMvFr4gyE
	IOITdg2YQoHO3pracZOBfqwxYKPdD/ApmJJA==
X-Received: by 2002:a05:6830:6414:b0:862:a48e:24d7 with SMTP id 46e09a7af769-8668408ee70mr6272644a34.23.1798075889435;
        Wed, 23 Dec 2026 17:31:29 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:28 -0800 (PST)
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
Subject: [PATCH 07/12] clocksource/drivers/qcom: Unmap the event registers on errors as well
Date: Thu, 24 Dec 2026 01:30:23 +0000
Message-ID: <20261224013057.3518964-21-oss.patchbox@gmail.com>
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

msm_dt_timer_init() maps the registers twice, for the event timer and for
the source. Commit ca140a0dc0a1 ("clocksource/drivers/qcom: Add missing
iounmap() on errors in msm_dt_timer_init()") unmaps the second mapping on
errors. The first one is still leaked.

Unmap it on every error before msm_timer_init(), which starts to use it.

Fixes: 6e3321631ac2 ("ARM: msm: Add DT support to msm_timer")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-qcom.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/clocksource/timer-qcom.c b/drivers/clocksource/timer-qcom.c
index ddb1debe6a6b..8154f8491310 100644
--- a/drivers/clocksource/timer-qcom.c
+++ b/drivers/clocksource/timer-qcom.c
@@ -212,7 +212,8 @@ static int __init msm_dt_timer_init(struct device_node *np)
 	irq = irq_of_parse_and_map(np, 1);
 	if (irq <= 0) {
 		pr_err("Can't get irq\n");
-		return -EINVAL;
+		ret = -EINVAL;
+		goto err_unmap;
 	}
 
 	/* We use CPU0's DGT for the clocksource */
@@ -222,19 +223,21 @@ static int __init msm_dt_timer_init(struct device_node *np)
 	ret = of_address_to_resource(np, 0, &res);
 	if (ret) {
 		pr_err("Failed to parse DGT resource\n");
-		return ret;
+		goto err_unmap;
 	}
 
 	cpu0_base = ioremap(res.start + percpu_offset, resource_size(&res));
 	if (!cpu0_base) {
 		pr_err("Failed to map source base\n");
-		return -EINVAL;
+		ret = -EINVAL;
+		goto err_unmap;
 	}
 
 	if (of_property_read_u32(np, "clock-frequency", &freq)) {
 		iounmap(cpu0_base);
 		pr_err("Unknown frequency\n");
-		return -EINVAL;
+		ret = -EINVAL;
+		goto err_unmap;
 	}
 
 	event_base = base + 0x4;
@@ -248,6 +251,10 @@ static int __init msm_dt_timer_init(struct device_node *np)
 		iounmap(cpu0_base);
 
 	return ret;
+
+err_unmap:
+	iounmap(base);
+	return ret;
 }
 TIMER_OF_DECLARE(kpss_timer, "qcom,kpss-timer", msm_dt_timer_init);
 TIMER_OF_DECLARE(scss_timer, "qcom,scss-timer", msm_dt_timer_init);
-- 
2.56.1

