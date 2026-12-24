Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075900;
	b=vQePk6epxRUITA6GpoxOxB5v3QkTA43G6IqlZr0gBNF8NpZJAt2noNhTJuQfbjb5VIc0
	 6SW7FwjrzvaDVksMdMAIIzQ2bMLPg1s6lJyCGrnbl30o9gokZNEbA9k79BLoEw29C+t6l
	 pg2Hw1pH2tb1shp+a3gH3DrJF8UujVxH7TlEwl2lepgfWrro3HoFgJbM2D9/8iOmnhlj2
	 g74UD6Pxtff0JfKlBYAPs8SKPDNjpB58IWRHJMIpPqPohTlIiXQkZZ87GKp1KytCqlPJL
	 9qjAojROvAzoNaP2XNhIHRdsKBgbIpw2QwGGdfQPFcpdzlxuA47nkQZKncZvsM7EEOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0/GM6ndOagr0ncw/0GwCgLfSxbb9AK2XinsIApxAYOQ=;
	b=vtmJxSSDDdp8AtZ9ARwsbfbFdVVC0pvPnAHoUlDfqw4DQbXHcwQTPxW4and0iPeisC5Q
	 TP+5HQO3tmCVs+7Hg6EaIzrtiC5WTCmPVXitfmveFZIy+Dg5WIBH4z6+PTQueUDS5XCly
	 jWZnJn577jvLk95jJ0/dF4muv2Duo7OElZmqvb5pKI22wHu63WuCX0oF/XsdTkJQyGgMr
	 glWUCsF7J0Ig+Pa//dmIKz4HWl12CxrMateuEmSOizhoMaxTey3s6ZztR1tgpmjfpjbOR
	 tKbHVZEcPYNAMjPQbYuWLoo6BGEDJpMf5/9gK4xCxWVMXKJSVBuoINEGH8QZkRQ2JuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ap155CEI;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F00FD606A69E
	for <linux-samsung-soc@vger.kernel.org>; Thu, 24 Dec 2026 01:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F00FD606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ap155CEI
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-866a9a463b2so286410a34.2
        for <linux-samsung-soc@vger.kernel.org>; Wed, 23 Dec 2026 17:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075899; x=1798680699; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0/GM6ndOagr0ncw/0GwCgLfSxbb9AK2XinsIApxAYOQ=;
        b=ap155CEIgwbEGYndkPL44fY0gBKsf/7WssELagaV/WHntz6bAhqRDdtN3T2trAECyy
         897lifV0NWLOCA9heHX8gfDruYkM28g+kOzzll/CNUUxz21KfEAh/TaewW1TB6M3PxNo
         vxK62VYFqU4+kx3hnWgaiJWCFOttfLGkyLUT6S+4oQkcFcugd4COgBk7K4tE/oRtjW2t
         R3MMaqfcbaoPZ5S6ROx+HmAlP/9xlu4+jy92jXtj2492fphhl2e9ly7wntj2uG3cFaft
         bkFavgF1RE3lQ1/Yk7zhjZgHGD9ku0+0wTNlnO2xAXAsZ0sFO6K/b66b/m9BP3ayNJNN
         /Ltw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075899; x=1798680699;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0/GM6ndOagr0ncw/0GwCgLfSxbb9AK2XinsIApxAYOQ=;
        b=BiG4hSHsFXoNqRspzBWItYxRvGevz/SsI4sqphmSTsWoN0cKEzNaq3igQdffWzffR4
         slw7C3AwXGVGyoQDgbKjz9hZGiVNp4eyfYVgBRRXgXFdjNCyjUB6x19V031tVVFz2uuL
         8tZh68oUrJV1laI+zlqqjNtckJdv54ffjR3O86jKaDozj5NljJtCk1zQR0fHo2IjZGbn
         QStJktc7vkMydApXA6tEAlwORFDR6ownYbNeMMROLMuf8Qi2oeuqZKQhfBcSIVD/F4j5
         yBEuCVUM8weKQZPBZ9RJAB9Y/NKaq+zCV9VjubLlhsDAiRUTKNuT4wC66aGfeTFMuKCO
         8FHw==
X-Forwarded-Encrypted: i=1; AL+hErEYgQEAW2AA0L8fXWjZS2WRJLp84q0S2ZJwuC6LM5Q5/SyG7YlNS3OA/pTnYQNDTXCXJUO3q24QfCUfS5s5+DNdIw==@vger.kernel.org
X-Gm-Message-State: AB4q+uErMJnZn2aT51fQQ10igH/lkhDfc0Mak/MuRWuR1FlyV97MxxfF
	dy7cUuvOyXrZ3agxLX0aEunZtm1dzr5wIjwaA5jyKCMGou9Be1xLBc1S
X-Gm-Gg: AZFdTZd7XiKlLtek+k8rxJhqcZupXXjgDXUShgEjPnblL2iVXz5W23h/MoIGDWrFCXc
	mkMYXeWKTR4q+ByfHnqhxM6Rhq2BKbOldIWcDRUTpBZYdErkWDglib3ZBzzS37BD9cGo+9fIJft
	ZRtCQqvrALVqIUOZhnrZCmw8Yvwv2SRCif3fU87RIJVee20dgFktIHzpQ8pLbBsRp7lIBBtPIW7
	NcLbMeo5BYUzSHHSH6KrF7ib1/FL8ywvKk/9UnwPHCkYccgpsBlnsd+PK0TRucPSHsvD82a9vYl
	hMh1I/dfHbaECbKzntto2RPruBgGxU7R/5IMqED5lZ+fYJLpARfv8W5rBbrGaRMsvbLWgH2Uz+h
	dKleh1LLHmzbxI7XWpY+uvj1Se74UeKjUQKuixrgL1DLR0edSt7SuQ7w4WUfB4RJTBVEexiiCda
	sRU20xNGHdGbJulKZQ7IFOi8BVKgdpPkphhKg18kBNY9Nll3bgJb6e7vQKxwZKVz7xxrKSm+ymh
	x8n/SD0rZng54QuYa5NwgFDY0N4w8twSq0zrlVQjGY3CuF1Wzhsy/ToadNTBfyb11fCVdQ4WrTd
	dDcogDirYEU+sEy4yVHSeA2Z8LFNXmc4qQHwFuEM5uPLTPPoUfXFb2a+e7UyvSePhEyJ8dYKjus
	mDzx1+cDOum8csFDbpmnvedqAXz5KZP50PKjve+NpEmJxy6cPUELF2Een6J0Osbkrnuj05Pj55t
	9vEk3bSb8bal6T
X-Received: by 2002:a05:6830:264c:b0:866:6b2d:67a9 with SMTP id 46e09a7af769-86684080f2cmr6193235a34.28.1798075898967;
        Wed, 23 Dec 2026 17:31:38 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:38 -0800 (PST)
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
Subject: [PATCH 12/12] clocksource/drivers/arm_global_timer: Put the clock on init errors
Date: Thu, 24 Dec 2026 01:30:28 +0000
Message-ID: <20261224013057.3518964-26-oss.patchbox@gmail.com>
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

global_timer_of_register() disables the clock on errors but does not put
it, and when the clock cannot be enabled it is not put either.

Put it in both cases.

Fixes: c1b40e447af8 ("clocksource: arm_global_timer: Add ARM global timer support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/arm_global_timer.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clocksource/arm_global_timer.c b/drivers/clocksource/arm_global_timer.c
index 5e3d6bb7e437..18983f387ba9 100644
--- a/drivers/clocksource/arm_global_timer.c
+++ b/drivers/clocksource/arm_global_timer.c
@@ -404,7 +404,7 @@ static int __init global_timer_of_register(struct device_node *np)
 	if (!IS_ERR(gt_clk)) {
 		err = clk_prepare_enable(gt_clk);
 		if (err)
-			goto out_unmap;
+			goto out_put_clk;
 	} else {
 		pr_warn("global-timer: clk not found\n");
 		err = -EINVAL;
@@ -460,6 +460,8 @@ out_clk_nb:
 	clk_notifier_unregister(gt_clk, &gt_clk_rate_change_nb);
 out_clk:
 	clk_disable_unprepare(gt_clk);
+out_put_clk:
+	clk_put(gt_clk);
 out_unmap:
 	iounmap(gt_base);
 	WARN(err, "ARM Global timer register failed (%d)\n", err);
-- 
2.56.1

