Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823802;
	b=FX9+wCqjY7TmBiG3M+SJYqpt1Z+WHEJoMoeuGPJigz7tirkeNNikxSSPED2HmhHoEuSh
	 dmS7drmsnd2DaTFZYFhIqZs9XEztcbmSJ7Fod07bn6ct0IPw2s6me7ANP2XavGOPjovpf
	 NqYgQcWDVlDzcnTOQhxrBuPDmxGmXRLnrFUtTig2ZMxvN+B4BgYUXGBvfuTPKkSn+ylK4
	 qPGQ0fv6euEu8nlTvQzaiwZMyf1vZlIb2GU87C7WoNiw/PwxEvs1DIE6kkmeiFamBv9/j
	 Cjv7YZddyJe4aPLy7wOZtk9ccBkb+eS5t6mpbjKhE2uryC5kCRJ4QpwHEPzMJbx+USQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=atNmt3CBEFmzkUldXes7gCukY9bLHXTjO4GcIhDdQpg=;
	b=o0baHlBXVA7HeWFJ0GjoVgE2l8MMrvotQNCCdifV1BLZA/m2L0xTNchUWUlTdonU/jgP
	 GznHMGuEklHnMfZcLzyHd5ljd5MjDyEZMGnYeKpSV7ppVwonJ9+hrt2ukcKVMFcWFU09u
	 ehjtUghNTGt0Baavc9dgJ1PrzUFu04Fcmq3nWRHZbaWoGQIxOZMq4ByAhWfD+mnTGyvg5
	 RTQsyVo0OSccGsE2H/OmCSvrsa0bYVuBVi/QNHmfaeoJxdlYaonRrgg/GJRC1oODQUH+m
	 ZiFm3sik2LYLAiFdV4uMoJDAvVKWVddxaj9tRD/sPns+CxLnaHk1Mvs2NAFkVK8mdxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mSZjo9oe;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0A95606A32F
	for <linux-samsung-soc@vger.kernel.org>; Wed,  9 Dec 2026 13:43:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0A95606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mSZjo9oe
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso1471498a91.1
        for <linux-samsung-soc@vger.kernel.org>; Wed, 09 Dec 2026 05:43:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823801; x=1797428601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=atNmt3CBEFmzkUldXes7gCukY9bLHXTjO4GcIhDdQpg=;
        b=mSZjo9oeDMiGar3T1RQqPM0e1KPmpG3eSedSoecwxuA8lo39goeQjeSymMpU7FyxWW
         H0lolychMA8ivlYDhd7qjRa+OsRluTBsPu+9cBqbDjOOebjr9VRZa2kYnTFIixWXdNRF
         yK0iZWp+lCPU6/eqMiGOYK2VsSEF9F3Gx4ITU/vrsrHDC8y6TiolJFeh+1vlQScTv+0Q
         ZRbKdy7VWgnB+MV9q9HR2Lmt6c/kq3wspnV2XGr1BSlS8Pi09spwN2PfcmOv64OrydsS
         o6LAk3m0i9KaJd+FWrazqC7u/SkmL7wnJrnmIWV9JlsooDQLCXQa7GGw4eSgKnjkWPDz
         46mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823801; x=1797428601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=atNmt3CBEFmzkUldXes7gCukY9bLHXTjO4GcIhDdQpg=;
        b=BP2/TwVWxOSkq5BfqbuS4ytNy1m9MAteTNggcETlk3wdG/AZf3Ln8WkqCKHILq7KUJ
         NePbKFBDRfk0L7yX08EFeHP5J/HInUIqIBWasj3C16z+9LuOPZb67nQse4XVZw8MV7ip
         loFAzi8Qe6oJpPdZ8DAnqjwYyKWcywYrPGnk4wDpUDzKPjVoWLZr5zQy25yuLydSJBj8
         lM78imgCxhBhCNKJbpYRPVjck+E5ee6yJuMvfs5PSdQi/mnyZKycKJh2L4Z9zvWPz+57
         0lvc3bQsvsOWKfhrg8CZt0N8KDnqwOU2BFtbAektRucxPfGcWXLDEF7vm+7l3135b3tD
         r6Ow==
X-Forwarded-Encrypted: i=1; AL+hErFINI7sFdy+jAwWFiv/YjvXmbfVkwwYoP2pyjdU3v2sukVLj5OA9rhcugUlJdpLB0qcBFWZkVEbpUOGZKJhbgVngw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEaceomAmVvSFwXDY+N/1wM8TCkTCpXzkaAnjz4uqu6XojLsHUz
	esy7xP++rmWs+98jFxrHPfVqTao+0roxgerXs66W6FUKolT0Gr05kbP6
X-Gm-Gg: AZFdTZchT/9+PeBBpSED6nLNox6YSORK4KzvViww5YAaMyVLNw/ImmHRZTHgdKRc26G
	kDQvByg4NuW8Df/ghohpyEdKqsjtuJB1sJM9SXM/HUAFjSDAHqf90t7FxOzpWRgR84OnWcg5TTR
	UhwXRi0UUnc5e2I2EXLAKxzDySFWm6Nj9qu6efTyZxNdVp2vxLlfdcJod5UuXKyfsVWKn8ew1bI
	T/UblqeNOtyqOceIrsaXWxx7KL5/TGeDhgzY3KVTOopAnl0KJqDSH1XoU826X9KOHQsi6Kzt+9H
	PnpN42q4caonL6VvJaWDTFAQWNGpS4aYh6YeEnTj4Gjj6jcyJgIIHPKgGdcVaLtawPwN6xxOOcS
	aifP20rWEYlYqEIHUC2vl1RllmVOpvUHEO7WegcG6eVctsvVaTX1bDAeQGbBQ5wi0oOsu22x3l0
	adI2OMZhpzqyt/pkjKShtn3m1uWSAamHhro3V5jVnJWCPjPOdPMxNioTUXPcdxKdPjr0jqN5rWg
	HAcZ0OYSPGHMhuDOValSQXnKb+zkc3zfOnqf59NLvaRc5omq/oEwt3e0rxsbvQ59sOasKI+SGSu
	i+5nFGyjaaTT7iSBvNlAFlQbldmLujhmk6GpV92Vs3tBHmKm3uOZywIQkW3WGnTR79gUutHdadR
	DY1wRLxjciEoCm4cOhA3TSCEQGoB7mX7aQioGSHzsTqk=
X-Received: by 2002:a17:90b:52d0:b0:3b7:e593:e076 with SMTP id 98e67ed59e1d1-3b86f319842mr2232573a91.9.1796823801016;
        Wed, 09 Dec 2026 05:43:21 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-7932-5069-162a-9c7d-6588.dynamic-ip6.hinet.net. [2001:b011:2005:7932:5069:162a:9c7d:6588])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8846513efsm2252415a91.11.2026.12.09.05.43.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:43:20 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>,
	linux-spi@vger.kernel.org,
	linux-pm@vger.kernel.org,
	Heiko Stuebner <heiko@sntech.de>,
	Andi Shyti <andi.shyti@kernel.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org
Subject: [PATCH 3/3] spi: Handle runtime PM resume failures in setup
Date: Wed,  9 Dec 2026 21:42:49 +0800
Message-Id: <20261209134249.28957-4-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209134249.28957-1-s921975628@gmail.com>
References: <20261209134249.28957-1-s921975628@gmail.com>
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

These setup callbacks call pm_runtime_get_sync() without checking its
result and go on to access controller registers. If the resume fails,
the controller may be unclocked or unpowered, so the register accesses
are unreliable and setup still reports success.

Use pm_runtime_resume_and_get() and return the error instead, which
also leaves the usage counter unchanged on failure.

Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
 drivers/spi/spi-fsl-espi.c | 5 ++++-
 drivers/spi/spi-rockchip.c | 5 ++++-
 drivers/spi/spi-rspi.c     | 5 ++++-
 drivers/spi/spi-s3c64xx.c  | 5 ++++-
 4 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/drivers/spi/spi-fsl-espi.c b/drivers/spi/spi-fsl-espi.c
index 4ac8f9b067835..568c9ceb853f5 100644
--- a/drivers/spi/spi-fsl-espi.c
+++ b/drivers/spi/spi-fsl-espi.c
@@ -479,6 +479,7 @@ static int fsl_espi_setup(struct spi_device *spi)
 {
 	struct fsl_espi *espi;
 	u32 loop_mode;
+	int ret;
 	struct fsl_espi_cs *cs = spi_get_ctldata(spi);
 
 	if (!cs) {
@@ -490,7 +491,9 @@ static int fsl_espi_setup(struct spi_device *spi)
 
 	espi = spi_controller_get_devdata(spi->controller);
 
-	pm_runtime_get_sync(espi->dev);
+	ret = pm_runtime_resume_and_get(espi->dev);
+	if (ret < 0)
+		return ret;
 
 	cs->hw_mode = fsl_espi_read_reg(espi, ESPI_SPMODEx(spi_get_chipselect(spi, 0)));
 	/* mask out bits we are going to set */
diff --git a/drivers/spi/spi-rockchip.c b/drivers/spi/spi-rockchip.c
index 2cd2af3eb28fb..cfba4d712361b 100644
--- a/drivers/spi/spi-rockchip.c
+++ b/drivers/spi/spi-rockchip.c
@@ -809,13 +809,16 @@ static int rockchip_spi_setup(struct spi_device *spi)
 {
 	struct rockchip_spi *rs = spi_controller_get_devdata(spi->controller);
 	u32 cr0;
+	int ret;
 
 	if (!spi_get_csgpiod(spi, 0) && (spi->mode & SPI_CS_HIGH) && !rs->cs_high_supported) {
 		dev_warn(&spi->dev, "setup: non GPIO CS can't be active-high\n");
 		return -EINVAL;
 	}
 
-	pm_runtime_get_sync(rs->dev);
+	ret = pm_runtime_resume_and_get(rs->dev);
+	if (ret < 0)
+		return ret;
 
 	cr0 = readl_relaxed(rs->regs + ROCKCHIP_SPI_CTRLR0);
 
diff --git a/drivers/spi/spi-rspi.c b/drivers/spi/spi-rspi.c
index a1e5fae8563fd..a11170ca0c46a 100644
--- a/drivers/spi/spi-rspi.c
+++ b/drivers/spi/spi-rspi.c
@@ -945,11 +945,14 @@ static int rspi_setup(struct spi_device *spi)
 {
 	struct rspi_data *rspi = spi_controller_get_devdata(spi->controller);
 	u8 sslp;
+	int ret;
 
 	if (spi_get_csgpiod(spi, 0))
 		return 0;
 
-	pm_runtime_get_sync(&rspi->pdev->dev);
+	ret = pm_runtime_resume_and_get(&rspi->pdev->dev);
+	if (ret < 0)
+		return ret;
 	spin_lock_irq(&rspi->lock);
 
 	sslp = rspi_read8(rspi, RSPI_SSLP);
diff --git a/drivers/spi/spi-s3c64xx.c b/drivers/spi/spi-s3c64xx.c
index 46501ace39c3a..5946fa84a882d 100644
--- a/drivers/spi/spi-s3c64xx.c
+++ b/drivers/spi/spi-s3c64xx.c
@@ -1004,7 +1004,9 @@ static int s3c64xx_spi_setup(struct spi_device *spi)
 	if (!spi_get_ctldata(spi))
 		spi_set_ctldata(spi, cs);
 
-	pm_runtime_get_sync(&sdd->pdev->dev);
+	err = pm_runtime_resume_and_get(&sdd->pdev->dev);
+	if (err < 0)
+		goto free_cs;
 
 	div = sdd->port_conf->clk_div;
 
@@ -1054,6 +1056,7 @@ static int s3c64xx_spi_setup(struct spi_device *spi)
 	/* setup() returns with device de-selected */
 	s3c64xx_spi_set_cs(spi, false);
 
+free_cs:
 	spi_set_ctldata(spi, NULL);
 
 	/* This was dynamically allocated on the DT path */
-- 
2.34.1

