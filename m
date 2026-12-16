Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430639;
	b=VURRqhNbOO976edZQsiLAJl+XJJRLa/2a91K1hthVz5YWTF+wFTrFRzZvxdA0KSOwu18
	 ff0+BRpG+slQ8ID4rJ2veMqalgPharYFww/Ex4PKENi02j7gWCS1OiYmALWc4WyeW5Dcn
	 fVvxfcldn4a+HU0X1ftRH4t15LB6RqA+HM3MuQNIe4OndzN1U0XWQjZTMSS2vplcOoWz0
	 z7Vv0KRBiJUvLk/j6wc4Vd4Jp5ap1rJlpZHHiSxNcgRSmM9C2g5LdYUjgOkLjVqyHq6MB
	 b5U57xHgTprq2AKH0DOvskN8AtajdZ0Kw3R5PQxcAPK5PTnXAh2ZJtYUdp9S2SdOSAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mb7rwjo9iSJJbOPovW7cF7v7Jvzd0jwh/mGQfgwiyQk=;
	b=2G3muDXivYlDGGNvYuJTmhMZh3naMOjVnz+oAFQvxDd8FZppR52ebkOTXIf/aeFyEhka
	 i0zV5WTgZN5CXTIqnhcbCc9fevBz7TBIkNihAazZbRyk9ClvnbqcvmXnfbKWmxOOSrAhm
	 nrriHaIS4aUyhkXFg7aGP175wYOX5MXtJ9+WUuD70mJgvJrbEUnpdQMdFKIewDoqS1E2j
	 HmK6wCnlZt8iC5ljwoRz2P2nlMxYSmxQ8WElPzUpa4ZPbUID0UZeEV2d7La9tWyAylrmh
	 r8TIRiuWXT4E1smrwminCUxnAuSNISYPuIvBUWxgE9wrp60WCF56F2xzmX0S6tu3u2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="Z689ZS/6";
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2C10606A33B
	for <linux-samsung-soc@vger.kernel.org>; Wed, 16 Dec 2026 14:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2C10606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Z689ZS/6
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c50aaad19fbso246822866b.0
        for <linux-samsung-soc@vger.kernel.org>; Wed, 16 Dec 2026 06:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797430637; x=1798035437; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mb7rwjo9iSJJbOPovW7cF7v7Jvzd0jwh/mGQfgwiyQk=;
        b=Z689ZS/6b0tY2EMV2asm7rs0OgDJpPYPxXiwCoQq/rdO+DDk2sLdb/JgHPdWV+Z/rL
         jjl8tCZS3+i2OwsIArdOUDRQ4CmYBYFDA5c5TLhiZaYufwSutDdO4gS8M4XxkqDR/RXw
         KmXPdmAUpNK8lwbaZ1RX/dK0sm6JuhXrHMEA+j3Z5wZKmOpkocv8L3mFzPagYTMkLkQB
         pQnqDlY53j7hFcJ/5RDxJR172/7WIjPyT+/dKRbZvVS/EMc32jjdj2oxYIyrGV5h8tUC
         t7YyVML5beBPrsFYpbj8jDLHe3ezq2HVV5rUwV/s/SM57qBay7NiT7d+mlVCrqhENf0v
         ImKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430637; x=1798035437;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mb7rwjo9iSJJbOPovW7cF7v7Jvzd0jwh/mGQfgwiyQk=;
        b=MCeN+lNodVJPmO5xnkI/MN8AwdvuSI+EuD0x8MbAKBBSsFxBLVbcobuN9rmNP5xP1u
         XTHm635NoXE9vDgTV4XAt1IHT3nIF5w/2T0TPrumzitT0EUsDdsGQ03uynNObHaW4plm
         tBk9iVan7uTt17ZK1bpPZfQ+MOXxzsJgznBvQlm2UooqZ8z7JNNQAOnyaE8BjWUVXe15
         fN/YlI07d1ur+dEq2kXY18vGWm7CCqoU5n+6a+/aXv+miMfQvGFGcMk6wPWUCls4BeaO
         JjGDIifIMCM0Jqpe116zexQFVLQt+noRxrXXYydhpfdT3anpz3GTRgpUMyU0H8M2zzmS
         4qXA==
X-Forwarded-Encrypted: i=1; AL+hErHTb0IRxfc/INyNVMpTKyxUa0eL2iiq3xaVze2LNbtJEUF3RB5vXT8d9g0WnBTdsRgntZZ4xZQfh4ws9x5o0+ZURQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG3rc4hRS9sUBRR3KcYID7HHzqZil67+TdOuuGIAvX6vvwrG4/B
	FSfjIY4REYzQQIEmfitlvK3zqDlKC6nhq4uilsBo/1M6EJ7rhI+I8hQHxCFkLuw1Em4=
X-Gm-Gg: AZFdTZdyhmHGi+/PL3YncaP9qVtjt8TD2K6KghNnEwy0yxZul7roRa2Lzm7PhQHmvs8
	vsTajmzdwfJtb8ISudpnLZbjt1hsKSWMsJY+1IaXTu5X8CEJke8gDzzYMLq4zlhoH9qgK6V3Qel
	AKCFxKPjLE6unfpzegjPmorRXcx5cd3gXEE7Iua4s/w/QDezLI0Kpxo7zF5la68qSx1sjf6cmwq
	5gsCx5bJkiXNkCrnX/FleIBA7RmtPHb0nsvOvTNGoMonlqO/7QYngL5Zxof1rTTT2TSvCyKpDle
	8mJucZnZ5m8qZMy6LARMCWj2/UHuaRRURCfLA9TE/HDf/8xxv5VTKC4ce4XoWYk/AQSqYZWsw4+
	WVAbTSMV3wsLvYYp4yBsiWbC+I3pFN433ofcJEvO8saut16zE+SJuNGw1tcW70mcU146K0glHmS
	wy96CEsCqKbqOIFHA0ugm1L5gqyYPt0pV4OduAfHKTBaM0xzy9UePcpBwmkXXOgX3LGdwLI/Dpk
	Iu2EtNjGOyB5nZJh3hvRpg2QCGG5HbFPmi8uuGAbdESqgXQeNy7E80DoOKuM8ZtEu/43yOJd9aV
	sA31z0c78+cokSHk+OyozSymijqv5cF1dnkq3yrsqC/fWp8vj36Ts4QiYDaK9kYePtDZH1JNsoS
	HQ02PibZdvWn+TzpHiX7CPXY/WmKx34u5rzn6+k0=
X-Received: by 2002:a17:907:2d9e:b0:c56:9055:25d7 with SMTP id a640c23a62f3a-c56905527b4mr26660366b.15.1797430637155;
        Wed, 16 Dec 2026 06:17:17 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed0da1sm85262166b.61.2026.12.16.06.17.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:17:16 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 16 Dec 2026 14:17:01 +0000
Subject: [PATCH v2 2/2] mfd: sec: Use REGCACHE_FLAT_S for s2mpg1x regmaps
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
Message-Id: <20261216-sec-acpm-fixes-v2-2-6f20d64def7a@linaro.org>
References: <20261216-sec-acpm-fixes-v2-0-6f20d64def7a@linaro.org>
In-Reply-To: <20261216-sec-acpm-fixes-v2-0-6f20d64def7a@linaro.org>
To: Lee Jones <lee@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org, 
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

All S2MPG10 and S2MPG11 regmaps in sec-acpm use REGCACHE_FLAT with
.num_reg_defaults_raw. This causes two problems:

  * REGCACHE_FLAT does not implement .drop, so when an ACPM write to a
    non-volatile register fails, regmap cannot invalidate the cached
    entry and subsequent reads return the failed write's value instead
    of hardware state.
  * The common and meter regmaps on both PMICs, as well as the S2MPG11
    PMIC regmap, have unreadable register gaps left invalid in the cache
    bitmap by regcache_hw_init(). When debugfs inspects those gaps,
    regcache_flat_read() warns about a zero-initialized flat cache and
    returns 0.

Switch all seven s2mpg1x regmap configs to REGCACHE_FLAT_S so failed
writes drop their cache entry and unpopulated entries return -ENOENT.
Also drop .num_reg_defaults_raw so cacheable registers are populated
from hardware on demand instead of triggering eager probe-time ACPM
reads.

Fixes: 5338709089b7 ("mfd: sec: Add support for S2MPG10 PMIC")
Fixes: 3a17ba6557e2 ("mfd: sec: Add support for S2MPG11 PMIC via ACPM")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/mfd/sec-acpm.c | 21 +++++++--------------
 1 file changed, 7 insertions(+), 14 deletions(-)

diff --git a/drivers/mfd/sec-acpm.c b/drivers/mfd/sec-acpm.c
index b62372235a88..dbf0fa7bd2df 100644
--- a/drivers/mfd/sec-acpm.c
+++ b/drivers/mfd/sec-acpm.c
@@ -89,8 +89,7 @@ static const struct regmap_config s2mpg10_regmap_config_common = {
 	.rd_table = &s2mpg10_common_rd_table,
 	.volatile_table = &s2mpg10_common_volatile_table,
 	.precious_table = &s2mpg10_common_precious_table,
-	.num_reg_defaults_raw = S2MPG10_COMMON_SPD_DEBUG4 + 1,
-	.cache_type = REGCACHE_FLAT,
+	.cache_type = REGCACHE_FLAT_S,
 };
 
 static const struct regmap_range s2mpg10_pmic_registers[] = {
@@ -142,8 +141,7 @@ static const struct regmap_config s2mpg10_regmap_config_pmic = {
 	.rd_table = &s2mpg10_pmic_rd_table,
 	.volatile_table = &s2mpg10_pmic_volatile_table,
 	.precious_table = &s2mpg10_pmic_precious_table,
-	.num_reg_defaults_raw = S2MPG10_PMIC_LDO_SENSE4 + 1,
-	.cache_type = REGCACHE_FLAT,
+	.cache_type = REGCACHE_FLAT_S,
 };
 
 static const struct regmap_range s2mpg10_rtc_registers[] = {
@@ -172,8 +170,7 @@ static const struct regmap_config s2mpg10_regmap_config_rtc = {
 	.max_register = S2MPG10_RTC_OSC_CTRL,
 	.rd_table = &s2mpg10_rtc_rd_table,
 	.volatile_table = &s2mpg10_rtc_volatile_table,
-	.num_reg_defaults_raw = S2MPG10_RTC_OSC_CTRL + 1,
-	.cache_type = REGCACHE_FLAT,
+	.cache_type = REGCACHE_FLAT_S,
 };
 
 static const struct regmap_range s2mpg10_meter_registers[] = {
@@ -217,8 +214,7 @@ static const struct regmap_config s2mpg10_regmap_config_meter = {
 	.wr_table = &s2mpg10_meter_wr_table,
 	.rd_table = &s2mpg10_meter_rd_table,
 	.volatile_table = &s2mpg10_meter_volatile_table,
-	.num_reg_defaults_raw = S2MPG10_METER_BUCK_METER_TRIM3 + 1,
-	.cache_type = REGCACHE_FLAT,
+	.cache_type = REGCACHE_FLAT_S,
 };
 
 static const struct regmap_range s2mpg11_common_registers[] = {
@@ -273,8 +269,7 @@ static const struct regmap_config s2mpg11_regmap_config_common = {
 	.rd_table = &s2mpg11_common_rd_table,
 	.volatile_table = &s2mpg11_common_volatile_table,
 	.precious_table = &s2mpg11_common_precious_table,
-	.num_reg_defaults_raw = S2MPG11_COMMON_SPD_DEBUG4 + 1,
-	.cache_type = REGCACHE_FLAT,
+	.cache_type = REGCACHE_FLAT_S,
 };
 
 static const struct regmap_range s2mpg11_pmic_registers[] = {
@@ -327,8 +322,7 @@ static const struct regmap_config s2mpg11_regmap_config_pmic = {
 	.rd_table = &s2mpg11_pmic_rd_table,
 	.volatile_table = &s2mpg11_pmic_volatile_table,
 	.precious_table = &s2mpg11_pmic_precious_table,
-	.num_reg_defaults_raw = S2MPG11_PMIC_LDO_SENSE2 + 1,
-	.cache_type = REGCACHE_FLAT,
+	.cache_type = REGCACHE_FLAT_S,
 };
 
 static const struct regmap_range s2mpg11_meter_registers[] = {
@@ -371,8 +365,7 @@ static const struct regmap_config s2mpg11_regmap_config_meter = {
 	.wr_table = &s2mpg11_meter_wr_table,
 	.rd_table = &s2mpg11_meter_rd_table,
 	.volatile_table = &s2mpg11_meter_volatile_table,
-	.num_reg_defaults_raw = S2MPG11_METER_LPF_DATA_NTC7_2 + 1,
-	.cache_type = REGCACHE_FLAT,
+	.cache_type = REGCACHE_FLAT_S,
 };
 
 struct sec_pmic_acpm_shared_bus_context {

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

