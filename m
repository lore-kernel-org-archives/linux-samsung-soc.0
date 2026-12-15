Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349467;
	b=wnKv6CnyzrOKfLi4hmsqzhgM7ItQ+AUtlR0zXsNSl1GvwEEh6oMJpnEhMfRvdUHExme3
	 TUXKVJn5knFOYKtfh+tsqVe+G3nlay5Cgmdd+oAyApIFX1KoOtCOXy9KhwOC3DLjtORYk
	 fvQG1hgTceOwE9y5MAlFYAWiFjz6t8RDrPyWvrPngfdD6mwtAW38859/Y8RKX6gKkWWV/
	 VwSWIVWxokmls0OEYiipzassZGC3sRmbhq4r87TnAIJaXXV9JrgS2yncysrKlv43bvZX4
	 hPXMlUidXj0GSROirX4YJMplIqy7rvl7qHA4CWwMCap1rBgJ9wmPjlzWIYOiI2ML7Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=n/Z1idUwY/sNqG32PdCk/3AURffxPQA+v8ghUaJOIEY=;
	b=WqYV1enhZIEL61s8yj4LnI5c2eDKuuSRxDyOeyvAVZWIU17PKqPyz3l2WiGPR1XGqc22
	 /ILpNa82dB3hgJ4VAyEXbI8Vkz1d2jUykqAOrmX6iI6G+5Y/jxQm6MakkEDhiPukG/mW9
	 77m4FdT3Q56iOmmeVpkhHL5GernGpxNyKuEvS2cfINqZIo4VqIdefC5MR3OsRgwdkJm3Y
	 BTudUtsbWeYhDAnlqr/R4zPWyNPrayhtHUC8yWjdSRBbRxUOS9TpuabaEJT0M4JLVtRMp
	 ea4KFpkrnyXPava5e03cTqCBPLDLJbt3fZ1zMak9HC6NxiTEonDv1PqKm6J5H75HK4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PIVQOUT8;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D231606A331
	for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 15:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D231606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PIVQOUT8
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so971318a12.1
        for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 07:44:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349466; x=1797954266; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n/Z1idUwY/sNqG32PdCk/3AURffxPQA+v8ghUaJOIEY=;
        b=PIVQOUT8RAfd5cenY8aR8/WM2nb4Ze0aHYmxPwHW/ERsNjRvWa0/ntWvBQ7jyXC2oo
         5jAB4RWHiJx3vcuFbd4am92XRbuE6stlF1Cgl54SSRnKOoAtXBJ4PWfcG07WQJssc+HL
         +ds0ZmEmpQ6vMu7H/rWbP55P1moV0OKjbC88UWiUH7hcPe9BBkTcCkYVS2ozwZugO06L
         QqMy3ghYnStPTkShITzvNEQopaEmjsRsEbifG8KNvlqlgPQ0xrj6OyywjMPjiJtAfSHE
         XuTQ6ZX3xDwdWBRG8pjgDCX1Lka3mnFpDfttG2EWyxPuUnetkqmegBZxJpXy2TTu2uUo
         5I7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349466; x=1797954266;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n/Z1idUwY/sNqG32PdCk/3AURffxPQA+v8ghUaJOIEY=;
        b=Nl2GAoI2+JIL0Ah2iJOZ5CoEWOSAdicSUf3jpml/erg9CQ3FzWqaMV3CHXDl/O93QF
         /XOSj3UD3pheQp8eV+49Z1LwZMT8Di5Mp0KulAF744zJp3GwuqGJg6TpKZQjGV8+7RzA
         sGvXri6tVj8lvbXR4p7s1omq9ROAeENOXGmNCXJTjMkv/yPDJql2C8qnkTv4jm7WZcY/
         +4LA0IlwwwtzTp3EoLapuZSNKEGIWXC/C8pzTaI7VWKM2rxihITOudzCutzxsU8oLLQG
         SQgkHRsz5XAxVJW0s9dQtaEyoyRPc13+kWWrgg9PEY6IF4CYgZSUCg0GKpW3EsBKOMep
         rPSA==
X-Forwarded-Encrypted: i=1; AL+hErEq+aFoKJ7TRdH1dtYTuL5WFOm3B8O5i7/S3cxnlqi8NvvHmHPCNEXpmomOIbAWnoInFWtYJPD1KyDPoimucrWonA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8HJsT0LFYLJjmAFm+UHgAqMC78DTW2vDB27Daa/DAw4KujvGCx
	MdqO6WmqO9+nsu5xHOHrF6gNHIFrh0SN4rJVLpe4fDJEKu7eEOWJceiJqRvLpnIdj34=
X-Gm-Gg: AZFdTZc3hyGWZKxDXdl5NVXuAropKNU+l7lDAZAipJnKOvZCJO/qMCrRmOn5EM7f9+o
	4q+1MUIVUsQStF8ScnIcuzzhaCMwi4JhgEtDoxqHWSkfUe569lekkqEaKAOcd5AQti1SRDh/qEa
	mTHggkIzau6LpCcCaEchkdFKJQr0wPQhvV58NgumQxicc1KaG0dEJXnuo+rgPq1DwwVex00scHI
	UuyaWhWXXwH8m+ueZP3856TVzsXr1B5qvs6c8jis5NyegGsqr9rLmmbaUPfUzEcOTL/QQF5pq39
	g0kA+ZERQcVYAeGz/JeRNlx22uaxhNTZcDwuN0Y/FgU8zhjUraxegPAfV4RcUwyjogprX82uTgo
	oGLi/hEKfbMizlwmufyHB7dg4dCcVEYV/aEAD2zIXJFLm5a/2AvnkMslohTtGAp+QvoV+C4YXDV
	rDRqmMJ6DpkaMUYA2SPgrZ3xOIXV+FQ/kjZHNCWVJpneDlYMD51pzWpF/s+ymi/Zv6jLrCRH3T2
	DWhyAMECg48DCQP4kFePzXwQu6tbWcUa3Wx6P6RjPhtWZySyhaPzDm0FCTKw11M9kWyoo7Kt/YD
	ldPf4hZcAk7+fJEhKBcFZmOk3/Oery6KElnMccZU6GzxpMoXa/EOe7xplhodL71qFIVzq3iT92d
	ssmRxDS6opk4/GfiL+eP/xiDEB/tRyNslOiGLKwM=
X-Received: by 2002:a17:907:d40e:b0:c50:5d6f:df2 with SMTP id a640c23a62f3a-c55f3c07568mr647341366b.45.1797349465653;
        Tue, 15 Dec 2026 07:44:25 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:25 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:11 +0000
Subject: [PATCH 01/11] mfd: sec: Mark s2mpg1x METER_CTRL2 as volatile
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
Message-Id: <20261215-s2mpg1x-odpm-v1-1-4e28d6b77caf@linaro.org>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
In-Reply-To: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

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
2.56.1.987.g2ec0ab4260-goog

