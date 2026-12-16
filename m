Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430639;
	b=IzywxvzE4RcLGeJURdXsjWj4M99zynxxc7cNNNdrl0a1o42pao1BZKLTAm+qpricbm4w
	 yw0AANGKsT5kyzUXk8mUHNkTcQ7fV4ITiYhHp+ImZaIeQk2TCgOaWnqiM23cVdY+mxnjs
	 XelzbJvXgj6PXftdk8PY3sLNOHwzkG9y9/rLUWC+ATKf7T1aWb+YxjQN/IW9Wy+KRj0pZ
	 5/7/TmrT6MgEBuivgACQ/1WJBMYUlxb6aeOqW2gXLqVQ5yfODrG9ysfOwVI036RqmLKl1
	 rMBQkwvAPJ7XwbrTMT/jXsAR2p7zfpJQrNEXeKHaKptG29kizvRX548HeNfxC1mDLbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mOOWXuy2FuzVeev3aq0McnAdhnX9ycDwtRSD03TdA7o=;
	b=wZlULPSnJfu7NdRLjD7M7kBxClavfDXjWGArf2fzGuWyPaHGRR48t4smggZ/FOE2vW5Y
	 i7Ys1MHErP8CIlIyZq7YAb8bP3Q2VBRATsmesskpt5carIVNDToQKMulBtdKk0ICUSKbk
	 jbRIpFqP0KOaEpPOdKs6AKOTUM9tasrYKnlb0Lffe+miju5sFIAVmaY7oshiM89cDXrr1
	 vTy7uAIhcnRPiA0W65Kba7WiVD/i5+2CHoON3CEdL5rua6+l5KGWCIjsO19Fj7IWzpdrN
	 tecnwTFiGT2rhvervhDN+0+RLSoxypBmt5++23pUi8m9r8WJS1bciDNyonjCppKFcJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XUXpYCzH;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D7A6606A324
	for <linux-samsung-soc@vger.kernel.org>; Wed, 16 Dec 2026 14:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D7A6606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XUXpYCzH
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c521de65d01so171752266b.1
        for <linux-samsung-soc@vger.kernel.org>; Wed, 16 Dec 2026 06:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797430637; x=1798035437; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mOOWXuy2FuzVeev3aq0McnAdhnX9ycDwtRSD03TdA7o=;
        b=XUXpYCzHlWjX909wG+b+xwpVAuOU9RXYR/rjvpTJXVvKOXbjzsQtUMONj0YDEs+Bst
         tGfz6k6LQBeZLlyuPUCV/NrsIOe/XVQUu6HY1CT3LcYrBPTojGaz+IvaOXeF8gGR9A6Y
         sAy8e3185SuVpTF2x+Eqby4FJnWH5NQAN3zPnw8sqdsgkrluAtm1f0Swp+OwmQY/0HQN
         QneebVBD6kTYf9BU3K+cJ5K44iYrJ1QyVMw2qpPAdzR4TIreHTp9YVVMljVFypCz/hkW
         lwx5wr2kTGicFkFGVAXa6ewlQ1x+p+CBT4RXd1P9+9XqdcQFLk50jQnG2r5MzEMfV9g6
         DJHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430637; x=1798035437;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mOOWXuy2FuzVeev3aq0McnAdhnX9ycDwtRSD03TdA7o=;
        b=VmkzJ3fFoSVr79bjhhe4scohSH8XAq3qksGDBUY9ZxXh+v0J7nWaGKzgxBDq29sxcq
         aea2I470/7wq0mF2dp3tb2kGq5QcLOh+I4NMXHP761/VGlKYTMdRAwfgFmfeUu4VRRZr
         F1n9qXTfZtZHNqlbymZtop6PFcSxB+ruA8tUcxYoYlf3w05hCTp5olXBaBu2xT5FO0uw
         hPJi9IZ9eGaew2ckz4r9x1ClUZNuydn84htzn5VjQmddR6Ex3vMRi+dxofUQNIHjR8aU
         qNpwxl85esgOL6FW/EeDz1CM1NyalAaLiFZgrMJfIhRSqPdvrIrRxYra7hRAm7/LrSsY
         ysjw==
X-Forwarded-Encrypted: i=1; AL+hErHpUZtBU7aYqr2ySsmj6CKEzfWid36wyIekjs6FzV3ibsOKMNzPV005VU4Qan6iNTTyypmPZBqqMwp0HnbBRuoh7Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uH45rj8QZNRQQcMje7JfKjki85astNK96WPvqsA9DjDjL4qlacA
	VkEGWiY3mcg5nZRJoPfAU0OdzQpgx/J8AJm267Hiwa+vHmi+sBetiA63w0Xa+eShGiGl5bCADkp
	KDpqkqPo=
X-Gm-Gg: AZFdTZejPkWiL/fgM9/OyFJ0AYOgVSpdrxK40gJS+Rb6vDJOQb+ea3IQBq45szFdtpE
	8FtGefbWLXuAdMHGxqyJPyLJQ8ggTKSsLCntVRkti1+gDuF+TEPr+U8OYfp1YSg4rDMLjdD3Bgn
	FlN3vOYdQQ81lPCsyUqqy5K7nMLusLtU4GiFbu6Ta1g9hur5BvjdDHNz1cazQ9+go3+EzfytJPd
	Nox8cQO/MulaFo5aKyovTYdro2eOcqakgdVOlf5Oj83aKG/WABpxsrYkjDKwSWSNh6Jpyq+8nEv
	aUqb3PeTTYUK5xqIHDLbG42zp2h34UupvVcUtmvo6MBHHnLG+mXEyEhP/CZbDNed9Lbh2nMag9d
	mnsBSJdbPhOWuZANCg1Su/ZDfAOeo5o8qow1ARTwJxTf/UelGfzzOC0FCkXl94ptNyJfsvTAHq1
	gl63RQtQyOsfjlXUD5P16mgv9fN7F3w8qY3Wt9bOlamQvWigShpY8CJboe4YNljRKdTbsFxYAis
	RwcUiZlMkXDDZi8mluYuKfDXJiUzIorw+K62EsXOFKZceV8w9hrbrYGVR7mUeT+oJPBlgt/TXDb
	7NAIrj7UvGewCtXfNhKOGpRJHq+f5n+7CQ8+MV+6P+fS5crjSi4WIoNy3Ddy5olqxZ5Dh+la4Ys
	EsRTqdoh3ltsLBms4DB+WHPu9PIaFZznVZxDTIrk=
X-Received: by 2002:a17:907:86a4:b0:c52:5592:14c1 with SMTP id a640c23a62f3a-c566e61ef51mr255673566b.46.1797430636661;
        Wed, 16 Dec 2026 06:17:16 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed0da1sm85262166b.61.2026.12.16.06.17.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:17:16 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 16 Dec 2026 14:17:00 +0000
Subject: [PATCH v2 1/2] mfd: sec: Mark s2mpg1x METER_CTRL2 as volatile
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
Message-Id: <20261216-sec-acpm-fixes-v2-1-6f20d64def7a@linaro.org>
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
2.98.0.rc1.278.g4ba0cf19fe-goog

