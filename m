Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504960;
	b=OcS/inmnoCDS4g+Z3eO/m+eTnzGbMaso1Sh+yCy742rm3KqbPwg76s82CqzMTeyh1v+z
	 CSUAdPTMXPMaQ56HHxMQ6I5z6jtCruR4r0fZ1GPJ7XUoxocfIsc4xsLbxKrqMXwWJhe3D
	 4OSLVHCg80Rkram66khnSqg5LrmYaWIe3CzYBITjdUO5bktJ9jyXItJEb5VmxvxQQ9I8P
	 EpwrQwGdoYrCTPZEupPR1eqA8fFcBv+NCjLCyTtCGEsgGOMKf3ySMELJJvSdWiz+TV4bH
	 MbkIIAmqDk/3PpZeN245M8Y8gPmTyANGK7ma5kOhuwkGGm74Q60Yt7VBAwo5whVogKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kkWnq4oOK+NMsF/YgSJFxr0woEd6ycmzc/ehHguD+NE=;
	b=Ob0LjrmJqNrxs7QUZbIe/2ALKE1vjObkFLF9Z+idf6RAlnE1NJThEn7SViDltKQYkcl2
	 zdDVmrZzu4MceChaWL9WsvaawSzsMsy68aGo362UoATJJKCHpICBukcs1sl/aBhbMv1de
	 9X8s10OLe6Cz4OXcw/kUaakQj7GwCylfkYnedcsYuWYEfMXPnuSBYbfW3t1WaJbRRPIns
	 MtYstD0cOveX+a1cWnPds7qxsSOdpVXKyb+PQ3LVhkiZj0iw3jycPABLka1DJebRghzNk
	 SpGr/DZRPzYHHjaRircRvxfJqnx++f+keegxvdU1VPNpKJP4YhjE4aBoJutyiGPy8kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ATZfr+FQ;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 013E5606A683
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 10:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 013E5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ATZfr+FQ
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so687022a12.0
        for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 02:55:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797504958; x=1798109758; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kkWnq4oOK+NMsF/YgSJFxr0woEd6ycmzc/ehHguD+NE=;
        b=ATZfr+FQ9KUDyppTghf7PWoXV4LUxwfWh639OtdkIuW/Kc5Os7blCEy3kX+nuUTS/m
         4y6YHcnQVA9VVP8q5kLiCn18g8At+4zH59lxy4M/ieJFPi6lfOm22U1JoCz8c66BKhkx
         3abP6RU/oSDry5te/6yAp50sT1Q7RtePh3IvDe714eNzPDYSTs11p3Glv4ExS7MOI4fu
         YHu+1Sb/Oo6JUydSfrED1WX07g2U5eMHuTtt/S8UHuWmWVIEG4r9tjRmK21MQWOBf5mL
         oM6T6h8ohfj6nVX1nljcYnK7feCLGs+bUaTJYJgFkMi0p5bHSrDFx1jR3V9wJNfQKs39
         hxGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504958; x=1798109758;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kkWnq4oOK+NMsF/YgSJFxr0woEd6ycmzc/ehHguD+NE=;
        b=ITPKZKt9ehO6/kujKORd9faR5BQbcfJWiy2lIxgPFVJ4MciLXWqklYIDe867BHNehs
         a3Dhoke1x/EksajtBBKzb7YMVEZ0ZzVx9cd7BojBtDBsK8KBx2u0dyuRrWbmbi39yDl0
         AYgVlHcjPN2Ty5VUPvXsLNU/9afaT9ai1BReGqFhIQkGgo5J4Pg8q54v2vrrubymhXys
         Nwklsrsr/ls4LfDKLB9jyKkXXbAkt3JMW9m67T52Qdcp7Vb29xycCGkrkl4Y1j3Bbm1/
         tHpqeswpPmXAaS//LZXA9i3NCwczJfQ2RV5skc8vPOoj+2ZOlmySEAXwApUH6tKDO/Lt
         nS7g==
X-Forwarded-Encrypted: i=1; AL+hErHviXtHeNmvUBAFsNe2aHXF9V9LCtSop8pegMOoym7wqY6ydPWvZm40UQKLevbDCk/ns/ZVwTgfmXpAH76y+4BhTw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGqBBQx2QbkT97jmsW+c7AmCGShRmgdh1iOESM4Yc1B21QcaXRj
	TPp10z79wMnuYIykp85w3ilYLsY2sU12/VY12GymKYRtVVDGcyDn8XRyjIwGtGAcnFg=
X-Gm-Gg: AZFdTZfe9KBw+7TYIOQRuQH3o3hsfOekY6ndpvbQldX3FmX3D/K+BqrfadRB5/Is52k
	uYRYxXC35Bf6Spi5lcqteL9DasiwAgMQgbjWoyWf/5wGAnujaloQsVhDN6khHvzEpmMut1BLd4y
	zDy4m4GmujY6BAgDmjBhZ4Wu0em32IZbXjKRJPc4IGXJDOmjnbCyoggBh7HoMw1B+IoSqLlSmHq
	L5T5U+FoQApdViOnztau3omIHiSZZNMSXiEEx/OOuUH93DXysDF56+H08J07ToO9TU9p/C5+Jsv
	rrUgZ8FXfMWrBtG0fqH7QlHAbHcVNIB1SVNhn7W30NstlyWTDRL25GCLT0ZXOeMq1kQm3HEw96o
	zje3Yqpj54r5qgxJYjw19SumnbzGDhLpV74thE5selhuaYVhd2dE0ApNf++Hb/BH0fd0OKvsRFC
	ZkUBuOph7KQR739eTH9mdMTWOYNQMa2jEuZdp4jJAM93K+arFs1ZQX10jIQ4FA0R4VkBpDBuT6h
	lUMAHcTxc2tC+jGyhZDt+WHgSGYaL3M/AAVBnBMlDUrcBV5d+fBUwFTigxEvd61uTgIXxWGIjNF
	RPL9qAV3aLzg5Prkas2UdRPzLOzcXSGFGSDqUN2W4RaUeR0JF01bilk5ug8qtu7QyAIEcYb2l0S
	7VcpVyp4JhWuYZTwpqh+Rs3Zgg+kZEhTQXVGRTdw=
X-Received: by 2002:a05:6402:3717:b0:6b7:8591:4824 with SMTP id 4fb4d7f45d1cf-6cb35a51eaemr809451a12.37.1797504958349;
        Thu, 17 Dec 2026 02:55:58 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb28ec5868sm559422a12.11.2026.12.17.02.55.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:55:58 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 10:55:48 +0000
Subject: [PATCH v3 2/2] mfd: sec: Use REGCACHE_FLAT_S for s2mpg1x regmaps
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
Message-Id: <20261217-sec-acpm-fixes-v3-2-4eb28709fbfa@linaro.org>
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
Cc: stable@vger.kernel.org # v6.19+
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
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

