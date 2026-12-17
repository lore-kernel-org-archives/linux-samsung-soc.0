Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504959;
	b=TaulrHwQptXz/yG6aVX6aJ+MAf1mXLpi4WhDBZgETu9SQE1cRoQfrhTE4pYSwrENrEg6
	 cOuywfNbv19rBVKflslfTI3loxxygFqCwVL2G45dda9JiIGZSpUxRgVtpF8uI7FlTDPG7
	 in7QZheQK8e7B1aNL6s76WKGSYUmv9kFpC0QInrs3n2pbN2tcY+YKSqEKaDLDmhDO/Ne8
	 jaZRgD8cImOY8mb0lQJ/GPhztbMskX2OrUuEBEPhpK/UCWt4YBjgbbCfACv/LLD3a3iyW
	 R95zmrKW6FeXKnjpVlnmIyntvU1eTHMOAOes54uhGSWPY2A/DGqo4FiNe6/DuZckkUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=e3jK9EdyROMqCnNaqCF6g0UaMyHRnBLCsnAbPurXeLI=;
	b=LvrD8iJJbEyoq3Cbo3n+lMNd7HmpI/+wmlNlHeL6JlNKt7TIdXS2IH20j6nKSAMKkOmc
	 vFUvPE24FHpbs+G6rlVoUto+Hgtth4xzl5Za6jMsQR1oOvhyH9j/c4onrbsEN4BqJZp4T
	 z278hoR4xYjIh3LZIa4Vo8VRhAeFmfyG9dHKN9cKwoc1HA+FESpQQBFb9dxfQlB79DFW6
	 wB3IvdZkjxBtgHNEz0HqXkV5iHIy0rKv+h44vsVPMgtje9tbnaAhTPiqTCl/gEEZMTD3L
	 4CmEvwp+EKUf0KiAC6XSurg7Mi4naCIWW4WrrRhFF0cn9BzWo3jEtY+BfNOdBTg7Kfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aXhlFwRC;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B15EB606A332
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 10:55:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B15EB606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aXhlFwRC
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso678746a12.3
        for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 02:55:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797504957; x=1798109757; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e3jK9EdyROMqCnNaqCF6g0UaMyHRnBLCsnAbPurXeLI=;
        b=aXhlFwRClsvoWONgeEDWlClU1jjv8QjIFApQqelLG4HVGWXRXfMjQYve5zIjgOfr6n
         DNRuCIrLPqjISkEEMWu0o6lBFzuUizCvUVKfQ2VuKP7WieaLFBkrjm3joa+AapaPcopB
         9i/72KLFbMG4scL3auQ7FP1KcWw+9Ybhwk4bKxI7YLgNdUqsFK3uEsXQTc4sUY51XaiT
         01sjXz3/aYYHdoIIC0gk/fCr8JiIBXVO651ybYgaabV2eqjG2Xsfo+BilIv/yMO28KTH
         tz1g3ubTUmM4ASQsNxSkXoaZ731ajNmfg5AmG0IrVU02buXWLb294Roz4uZwwe4cTmSP
         Nqnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504957; x=1798109757;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e3jK9EdyROMqCnNaqCF6g0UaMyHRnBLCsnAbPurXeLI=;
        b=CZBKJBm4fPLe/BfxrrCQ5JVZWkh3cPoUzwA6Ld8tlp5U+FZpYN1buZGfMOw3mqTThS
         NAssKnM/F/HOhziGVryPvrnAcp5wmHzNRPgw0k+bws6A+45CzJYhrjWEbTZk2+NhLJbw
         Pj0lZukaBGLJEGQubd9kRWAHKT/vc8QSol5Wy3d/u0Mq0Sw95Sc1m0IuvwEnwaQVfOJ+
         1LZkCfTuUgj7Q9oCHLlhdFr+GcFm32R6WMimvWyGX4loo2geBC4QkJv7WrXzrhXk65HT
         PW/Sh+/6GYMTvYJFsSK7rIIBOoHA590J3DrTzDC5TLpIccKApqdVW5Zu01PnX923LjgH
         VZuw==
X-Forwarded-Encrypted: i=1; AL+hErGYCqFEBhlOBscERh8DgL4ZvS38SuUQDmrTQm91fizUH0zdmqG7IcCw5eRBvmDUq12Zma1o5TSQX2yIaeSelunSPQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHbAP4OkjXe8pykfpj795KdlyRglH80tAQVxojcp2v5v66B4Ryo
	VH8l3a7hC/2G8S5cwN5pqpKaspYh6jTOOeS4SVukD0alDfk678t803OiMJkakqJZVwE=
X-Gm-Gg: AZFdTZegYi8Fm5RuO4ImV9Oj5RqJV55uly8q8R5nWhJT1pHRpdpgXrXjE2yn88EQQ7u
	775E7RaKntAId0TdG0U4J7H18d6fE49WbcMaR15zkEb3fRrcM6WIRlHtL8vQ206YnYtFaxrzOor
	u+otRV2k/m1rkT/sHgkDGRlXEiD6udT4VKQ9e9SWIKFnr65D0BtYQjBDhjcxWdAINzvWR7dqDrE
	DglL4EDibpATHhTWXyi+qLAGKV3SirmXH30SX3tbvbx2MLZuuHXPx5IJAmFa3EsMoMYN6pClwVV
	0I9c1y2BASRHldLHoycy+nnqJwqygWe67lYeDMl8LS59jNoPqs7GWjnEW6uCZVAnashkQWkwnB5
	D2wzM4nzqA0iHRhyJNL7O+6qLZoIdkmLz1+V861lFtKP6MDblqlHn2jySp+QNpjeMwBHztiV5z6
	IMgN8iG9iudX0xUqNw30Rg5DMojAejwj5u56KzOhepzTBBq64gznyqBEJz+PX+IEhlng4fY5drf
	HYlVdbimUAvy7UVKVFOFvWet2i28IHvpve3wH0+7YR3I8OXjjYTSrJfVUGEqA24ROtx6yxV8v4i
	uPSLgkgUaRSxdPFNQWSzmKzTgE2OU2twIAxTzT+XGlK7tTVoX5uLSoUrwqMJzv0N39nryiRKBWW
	+wKwxoC0I5zmjCDzqQHwt7k7OdAETFi8EhjRT1wIpK05enZpYvEM3/pf93lVJ
X-Received: by 2002:a05:6402:4506:b0:6c6:7b14:ebdf with SMTP id 4fb4d7f45d1cf-6cb34ba2df5mr910194a12.33.1797504957194;
        Thu, 17 Dec 2026 02:55:57 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb28ec5868sm559422a12.11.2026.12.17.02.55.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:55:56 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 10:55:47 +0000
Subject: [PATCH v3 1/2] mfd: sec: Mark s2mpg1x METER_CTRL2 as volatile
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-sec-acpm-fixes-v3-1-4eb28709fbfa@linaro.org>
References: <20261217-sec-acpm-fixes-v3-0-4eb28709fbfa@linaro.org>
In-Reply-To: <20261217-sec-acpm-fixes-v3-0-4eb28709fbfa@linaro.org>
To: Lee Jones <lee@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org, 
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

The meter regmaps of the S2MPG10 and S2MPG11 cache the METER_CTRL2
register. METER_CTRL2 contains the ASYNC_RD and ONESHOT_RD bits though.
Setting one of them makes the PMIC transfer measurement data into the
readable data registers, and the PMIC clears the bit afterwards.

With the register cached, regmap doesn't notice that the PMIC has
cleared the bit: it skips the write when the bit is set a second time,
and reads return the stale cached value. Measurement data can therefore
be latched only once.

Mark METER_CTRL2 as volatile.

Fixes: 5338709089b7 ("mfd: sec: Add support for S2MPG10 PMIC")
Fixes: 3a17ba6557e2 ("mfd: sec: Add support for S2MPG11 PMIC via ACPM")
Cc: stable@vger.kernel.org
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/mfd/sec-acpm.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/mfd/sec-acpm.c b/drivers/mfd/sec-acpm.c
index dfba9e08e09e..b62372235a88 100644
--- a/drivers/mfd/sec-acpm.c
+++ b/drivers/mfd/sec-acpm.c
@@ -187,6 +187,11 @@ static const struct regmap_range s2mpg10_meter_ro_registers[] = {
 	regmap_reg_range(0x40, 0x8a), /* Meter data */
 };
 
+static const struct regmap_range s2mpg10_meter_volatile_registers[] = {
+	regmap_reg_range(0x01, 0x01), /* METER_CTRL2 (self-clearing bits) */
+	regmap_reg_range(0x40, 0x8a), /* Meter data */
+};
+
 static const struct regmap_access_table s2mpg10_meter_wr_table = {
 	.yes_ranges = s2mpg10_meter_registers,
 	.n_yes_ranges = ARRAY_SIZE(s2mpg10_meter_registers),
@@ -200,8 +205,8 @@ static const struct regmap_access_table s2mpg10_meter_rd_table = {
 };
 
 static const struct regmap_access_table s2mpg10_meter_volatile_table = {
-	.yes_ranges = s2mpg10_meter_ro_registers,
-	.n_yes_ranges = ARRAY_SIZE(s2mpg10_meter_ro_registers),
+	.yes_ranges = s2mpg10_meter_volatile_registers,
+	.n_yes_ranges = ARRAY_SIZE(s2mpg10_meter_volatile_registers),
 };
 
 static const struct regmap_config s2mpg10_regmap_config_meter = {
@@ -336,6 +341,11 @@ static const struct regmap_range s2mpg11_meter_ro_registers[] = {
 	regmap_reg_range(0x40, 0x9c), /* Meter data */
 };
 
+static const struct regmap_range s2mpg11_meter_volatile_registers[] = {
+	regmap_reg_range(0x01, 0x01), /* METER_CTRL2 (self-clearing bits) */
+	regmap_reg_range(0x40, 0x9c), /* Meter data */
+};
+
 static const struct regmap_access_table s2mpg11_meter_wr_table = {
 	.yes_ranges = s2mpg11_meter_registers,
 	.n_yes_ranges = ARRAY_SIZE(s2mpg11_meter_registers),
@@ -349,8 +359,8 @@ static const struct regmap_access_table s2mpg11_meter_rd_table = {
 };
 
 static const struct regmap_access_table s2mpg11_meter_volatile_table = {
-	.yes_ranges = s2mpg11_meter_ro_registers,
-	.n_yes_ranges = ARRAY_SIZE(s2mpg11_meter_ro_registers),
+	.yes_ranges = s2mpg11_meter_volatile_registers,
+	.n_yes_ranges = ARRAY_SIZE(s2mpg11_meter_volatile_registers),
 };
 
 static const struct regmap_config s2mpg11_regmap_config_meter = {

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

