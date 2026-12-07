Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667102;
	b=acc0p6y26NcUKmaJU2YDbq6Lk8K7bWrd62Y2Hjtd9aoLeswlyOQ8qieqtDMDYnC5JN5G
	 6X+Ov87AG3wrAFvPd0mSRR50lSTGbny11L3PN//rfkJ5/HyeIUam6ld0/QDFfgfGN68O2
	 jKiG5f08YAfVe2OOmoQVM0+A36t/YFSx+NQKWJ2Uw3Os4RXUocRM3UT1Ui45HXX+ClXO6
	 2wYC2LOK97+yH9uaDOecWLlm8LsD/ykIr7v/srSIMND+3TfkucklP7gpkGAv6AZMcRn9j
	 SCN/zdsFyY4bgKRYEL7lfuMawN29dKxQw30qnCW4jAIQ8JWatwNfoBOEabcL6rkficg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=izN3IiE9RcVAZ+PRPX+ZVfPlP/mjfQJWMCVoIGgGmLY=;
	b=VMIsLbZuusduJ8V1O0pGuBQcydgfV04c2iXCsVLQpJYraKuvArLcX+Mtq5LzzyGqbkW2
	 f7pR8zatIc+8/0pEvnUS5OqKWZrESI1iNvzLKNP7yGtM6ukYHwtWgTNJO/ZiA7ZweZqR+
	 faKib68SgjFWIRQx6btAVlgt03EDRHZpUdLJ+Si9hM4Wch6ru/rEZEzHU7DYU6TTRpksX
	 GXxkwf0GZh93JgLq/cs9k2z8ivuX6siGQHllBGaFwYgiJIMtRO5TxXvvZxvp3bC4gnQ5R
	 aajFcPE+LRJZj1YmBO5fUydhiXKSvQWdsomR7/Czeld+mfRt0CM52pS+UOK5uR+tF5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Q0sby5vQ;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B90606A335
	for <linux-samsung-soc@vger.kernel.org>; Mon,  7 Dec 2026 18:11:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36B90606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Q0sby5vQ
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so28855665e9.0
        for <linux-samsung-soc@vger.kernel.org>; Mon, 07 Dec 2026 10:11:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796667100; x=1797271900; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=izN3IiE9RcVAZ+PRPX+ZVfPlP/mjfQJWMCVoIGgGmLY=;
        b=Q0sby5vQzcrAt2RR2YioBXC8cYmMinHsg/Ipx28kvEUZwprUCZxpzrtItgmDGcLxiR
         DRbzUiqjBYdGz0CIMfhZEt/e6d1bDVsoKb12p0kekmBfpEuaI3Kx1NBFExIpyqHum1I7
         G+VCQhNKOooZsvFhqwFFsjeV6ymyT1FURrDCg2W9LNy1xCabht2zS72uAVTfrFJrryV/
         /xBlfyL5WlJkPGMbjO1HJeU1G4VMCrsTLaXzvxpntaoFFW71AZ3UKrJgtAGEhwYwJ/Ot
         e2gA1wj8oNEnAvN9qNP0evO4OthwvtjL/x1ApqnK48MwwZuLuIzUHVTbt/l8oaelK5/G
         XzTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667100; x=1797271900;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=izN3IiE9RcVAZ+PRPX+ZVfPlP/mjfQJWMCVoIGgGmLY=;
        b=VXSSDPx8VYwF3ytZq237l1hVMblp4qkQmSuBkhzy/E0bEGi+PRAuot+D+GzlF1bZtC
         GCPNzPLdlQoLQTvMTCcLhfwU3dybeI+ENlfsxHaVdWPki+tqeZi744f1oXhfF2jshg5c
         l9en9Vmzivc4vTtDyg0siMFLcqzrXGjRCa/GfT4XNFu9A4p/8Qp5h+ewDrXvLB9SmJfR
         RyR3HkmzBZQvnCq1P4f9dJVvPObijIrwgvVQwhdhNBqdpB6VmgeMbKQliNaj551FsSmL
         gbucaGECQkYY0JU6tH9ycqz77kQUF8+QK2jcphbcaghfmnYg9J818Y+EBjng0MnO71v7
         QF/g==
X-Forwarded-Encrypted: i=1; AL+hErGNpx31djzgghc/A+W8egDdGjnaRahPBK+SFU/NzUtaOmOz8dG17S8WNM6h/j41yTiMn91cx7d1cacK7/3sWtQ6xg==@vger.kernel.org
X-Gm-Message-State: APuU4Z88/6C/dT+2FEIUZ4gXhBaxslbEyp48eqvOF+JUQ2H1V5247cIV
	I84ZfA8UI8JKV9sRKaPgFAnxMgV2NjtmU7rSHQ3iehwDSgaSXaJJyX+9V/TIM3oM3qo=
X-Gm-Gg: AZFdTZdl4GGJCSJOjN6PGXyvpmvNwulg06noTvwOSlUncXYgGSBUMuRHXOtYGkjwtmC
	wOiC39wPI0HCCnCmr4Tw3hg6cqNoBIRwnDZXGeT/a0uPSwTAvLkNajThuT49DIyHttAbhLJXkoS
	yCEndQf8Rg3plSqPpcxOuj1riAaCf1husFMByiHnFDAp3MrntqFW1i7wpKp+5GPcblLyEK8tV7B
	tXYwUQapQ6654Ij4HuqK+7Oy1etbtWZs94pB1Xvy/ETyLWLEW7EyMFQ8p2u2HxWVOoQ8VnOBqLD
	QiQOSmFekNnhlmcfoADvVJgI1ymv+jpUcaXZJZ08zFwVw20H5o0hnGHa6XM6Rp6xVmTimoXvx4N
	SHb2qo7/02LujDG3lK2JdoHfBcsIwOFq6+H0TpHYOhLR5erDpNwX5zgOIDwL5pogM/6RU4PQN3a
	JBXE5O35tQRiXtzL/lqzkhFsFw2Zqak9BLX5B5b7zlV1hgVifBs6FyvfnJXqg7zhUDDG30QkXil
	yJkiTUW41sN74XpBWOXHEp2ZTOeGikABme+wPoultP5dS8iO071OzqPsXsfF8zOSbq+lcZuYtJx
	dWqkrfFFGoG6cTkpUFdHK8jaEi5Vy2RFF4xUyMIAOfv6IxKvK8/9hnYnkVNTh/WfW7pJdlAl09m
	zMsoEdDJCG87EZ3NWiSbXfJlGTdN2pC42RbGS0RUrUh3ymKNTTvK8ouj5QoVj9Iflott+RM9yf5
	oX27BlQpMnKUiEw2JyMIm5cZuxmw==
X-Received: by 2002:a05:600c:8b48:b0:4a1:dbdf:17a8 with SMTP id 5b1f17b1804b1-4bbeb6ee379mr259407765e9.2.1796667100530;
        Mon, 07 Dec 2026 10:11:40 -0800 (PST)
Received: from localhost (cmbg-19-b2-v4wan-170160-cust746.vm17.cable.virginm.net. [94.175.82.235])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c51f77sm8921675e9.12.2026.12.07.10.11.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:11:40 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 18:11:39 +0000
Message-Id: <DNEPBYTHMCUT.1MHINXXD4EL0M@linaro.org>
Cc: "Christian Loehle" <christian.loehle@arm.com>,
 <linux-samsung-soc@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-pm@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3 7/7] thermal/drivers/samsung: acpm-tmu: add
 .get_trend()
From: "Alexey Klimov" <alexey.klimov@linaro.org>
To: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, "Tudor
 Ambarus" <tudor.ambarus@linaro.org>, "Krzysztof Kozlowski"
 <krzk@kernel.org>, "Peter Griffin" <peter.griffin@linaro.org>, "Alim
 Akhtar" <alim.akhtar@samsung.com>, "Bartlomiej Zolnierkiewicz"
 <bzolnier@gmail.com>, "Rafael J. Wysocki" <rafael@kernel.org>, "Daniel
 Lezcano" <daniel.lezcano@kernel.org>, "Zhang Rui" <rui.zhang@intel.com>,
 "Lukasz Luba" <lukasz.luba@arm.com>, "Alexey Klimov"
 <alexey.klimov@linaro.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>
X-Mailer: aerc 0.21.0
References: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
 <20261207-b4-acpm-tmu-irq-storm-v3-7-cf7a288d17cb@linaro.org>
In-Reply-To: <20261207-b4-acpm-tmu-irq-storm-v3-7-cf7a288d17cb@linaro.org>

On Mon Dec 7, 2026 at 4:53 PM GMT, Andr=C3=A9 Draszik wrote:
> While a passive trip of a CPU zone is crossed, the falling comparator
> is parked and the thermal core only samples the zone at its passive
> polling period and when the zone reaches high. Because cluster
> temperatures swing by 15 K or more within 15 ms (heating under load or
> hardware-throttling at the hot trip), the core's two-sample trend lags
> the zone and step_wise lets the big cluster run into the hot trip,
> where the hardware throttles it.
>
> Add .get_trend() to report rising at or above the trip and dropping
> below it, caching the last .get_temp() reading under tz->lock.
>
> Pixel 6, non-debug kernel, 250 ms polling, one boot, 2 to 3 runs per
> cell, measured without
> "thermal/drivers/samsung: acpm-tmu: honour low if unpolled". That patch
> never arms the falling comparator with the trips used here, so it does
> not change these runs. Columns are TMU interrupts, peak temperature of
> the big cluster zone and the throughput of a busy loop on the two
> Cortex-X1 cores in million iterations per second.
>
> Both Cortex-X1 cores loaded for 8 s:
>
>           step_wise                    power_allocator
>   before  85-232 101-102 =C2=B0C 0.87-1.10  28 82-83 =C2=B0C 0.50-0.51
>   after   4-6    98-100 =C2=B0C  1.03-1.06  28 83-85 =C2=B0C 0.46-0.49
>
> All eight cores loaded for 60 s under step_wise:
>
>   before  3700-4450 104-105 =C2=B0C 0.64-0.66
>   after   9-95      100-101 =C2=B0C 0.72-0.77

So, the advantage of adding this implementation of ->get_trend() is
the lower temperatures, lesser number of irqs while maintaining the
same or better throughput (except for power_allocator case),
right?
This should be added to commit description clearly.


> "arm64: dts: exynos: gs101: tune CPU thermal zones" tunes DT polling and
> sustainable-power for power_allocator.
>
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---
>  drivers/thermal/samsung/acpm-tmu.c | 25 ++++++++++++++++++++++++-
>  1 file changed, 24 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung=
/acpm-tmu.c
> index 6331bec60b43..c6dd81d529cb 100644
> --- a/drivers/thermal/samsung/acpm-tmu.c
> +++ b/drivers/thermal/samsung/acpm-tmu.c
> @@ -80,9 +80,10 @@ struct acpm_tmu_sensor {
>  	enum thermal_device_mode mode;
>  	bool enabled;
>  	int fall_low; /* -INT_MAX while FALL[0] is parked */
> -	/* Last requested window, protected by the thermal zone lock */
> +	/* Protected by the thermal zone lock */
>  	int low;
>  	int high;
> +	int temp;
>  };
> =20
>  struct acpm_tmu_priv {
> @@ -235,6 +236,26 @@ static int acpm_tmu_get_temp(struct thermal_zone_dev=
ice *tz, int *temp)
>  		return ret;
> =20
>  	*temp =3D acpm_temp * MILLIDEGREE_PER_DEGREE;
> +	sensor->temp =3D *temp;
> +
> +	return 0;
> +}
> +
> +static int acpm_tmu_get_trend(struct thermal_zone_device *tz,
> +			      const struct thermal_trip *trip,
> +			      enum thermal_trend *trend)
> +{
> +	struct acpm_tmu_sensor *sensor =3D thermal_zone_device_priv(tz);
> +
> +	if (sensor->temp =3D=3D THERMAL_TEMP_INVALID)
> +		return -EINVAL;
> +
> +	/*
> +	 * Cluster temperatures swing faster than polling can track, so a
> +	 * two-sample delta is unreliable.
> +	 */
> +	*trend =3D sensor->temp >=3D trip->temperature ? THERMAL_TREND_RAISING =
:
> +						      THERMAL_TREND_DROPPING;


1. Why THERMAL_TREND_STABLE is not used? Is it because you want to push
the temp down below trip temperature explicitly?

2. Example. If in physical reality the previous temperature is 82 C
(let's say two second ago), the sensor->temp read one second ago contains
81 C and trip temperature is 80 C, then this func will write
THERMAL_TREND_RAISING, however in reality it very much could be
THERMAL_TREND_DROPPING.
Why THERMAL_TREND_RAISING is used for such case?

3. FWIW, if you have base addr of TMU block, you can try to find registers,
if they are present, for direct reads, that track so-called PAST
temperatures. Their names might be P(0~15)_PAST_TEMP0_1 and so on.
You can get up to 15 previous temperatures. I am afraid that some dancing
with calibration and trim data might be needed to get meaningful data out
of that.

Is it worth to use them for getting the trend?
Or maybe ACPM has a call for this?

Thanks,
Alexey

