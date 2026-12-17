Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546852;
	b=X5sD+U1aBMF9X/VF6cGyBkiXC1/jMaNo0uwsNrrE+Jpb0z91G+sxr0Uv1UtgVYtELi+K
	 G099iSzgfiHtNs1Q3UFt5SbIAcpJd/LWSKj4hxlVlJFWJbAQnKcwGTmB6cckkdozRRpN0
	 r3AcswN1S1QfBY5fIKM0QcNhPU5/bdfJet+IGHP+HsUfGsSidIt25OKFdFg7d8iw7tvTB
	 z3cwla2wRwBIGDPQrnW3e84sMFJwwRTmLmxKP5ovhN6dTJCMcP1QKRXoMYhBF2LKaEnUB
	 MWtnre8fsI9l8GO2wk+jIq/YOn2zapViN9s6I0GIZw5toX5R/+X/7It+qM7fhw+vm/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=szyXlu+StIt7h5m99zmwHS7wOGRk3v1xyJVPkstoaB0=;
	b=RdISECgaK25F6x8V7NP41DtB0DHHf0P37oMUDzp+9MNnaQUHQtI0ztA0cL4t7s8+Q1jZ
	 dl8rFzCWrrHgH86kqLcaNMcSg4j6TdvPsvhEFn2ej5+4gm423vVDYIDVuqEf15tLpDWiy
	 4ewByBLsYks73oMibJ7gpC4fTdb7FQRQcbVVgwg9Lh6LO/VrfmbgeEA9j/+FDhonm6IiP
	 rwK21drWWD8qbYZ6Pl+V1GOJjEDF9XyC0lovkgIroRloDduByTbY6DwnTg+gNEY45txUs
	 zRfAV56Oc77eaFaCV7JZm20eRJcdE4EGRSEwpa+Pr9LDsNNBy/nT09Y5rAQnBLe5CAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dB7oXPlM;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01D8C606A6AE
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 22:34:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01D8C606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dB7oXPlM
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c521de65d01so223828666b.1
        for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 14:34:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546850; x=1798151650; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=szyXlu+StIt7h5m99zmwHS7wOGRk3v1xyJVPkstoaB0=;
        b=dB7oXPlMNNzVN2Gyu9Ez45IxRdrSWeM3yG6GGbV2DRNTrDHL+2KXTpbYnSkO5rIx7g
         RylRQDfOlLL0eewavp3wdrKIpDyYfSWfxOnevlwoy8/aO3Vy3OiqfkwO91AHZUiLcyqD
         SzqgfIgH2uMx8nrzE0v6ZgEx0NzN9NXIfrVKErsHMluO4Zq5a5NYMRVwTSrKS95O/szT
         9Q/4O64IIhzbvaIU8nfJmEXQMZBtdBhQs+OvkiQTrInN1kWF5FwU9uyI0tVPQNKZSVEE
         v4V6EgKA7D2ma583+sZehcMauc6nBlBmYCOnd6eozUuyKMU2B3AeUffjA0b2kBESMBt9
         T3eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546850; x=1798151650;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=szyXlu+StIt7h5m99zmwHS7wOGRk3v1xyJVPkstoaB0=;
        b=lnCXRO0Cdz1y4r/vJSOfpVCi8ihEBQ+SLTBc1fy4K9vnJEQ+MsvaEZCwgt6tXSipyt
         HyNP1eIJfXgmo0Bj/gU5raO+U/ycFob8dzqwHFHIjo7wWCIsUCxejWs0lPgbHfv+5szK
         Y5ms3vQXD/cOnREb4BLplTEnxgTE6uu+tiaMPsui0BIGrpvjRw/t3ZCa9+ksOPba99yr
         PF5etW41YBEkGScdzRP/mPmKKv1syQ3x5+2eyTFgrzLc0W4PO4WptuyyGaqDYclUkrQA
         asSugM9fdjiE+pv2AIecSsNmdI5eQvR5brcg7Yvdhx9AZ/LzNp/HVSiOQdJElcAWmFfv
         Bj1g==
X-Forwarded-Encrypted: i=1; AL+hErGq8BCs1qgLJyEv5k0AdPzljY6pWvChrRFpJNLYpU9I+4fhx2A1R6RfVx5qHATLnTL1Zq3yaYkvgaPY9b+QBKaTyg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEYkeFqDAVcKBP5EgdBJ7OLpeB1aWHjiUSedeOovQ4/iVw7gXkx
	Fr4ACio3NL9BaIoXYZcgSq+6A2H2x4aXqoI3m13jLIMPiNg2xSgHF0if5Vi0hCdNrxA=
X-Gm-Gg: AZFdTZcKawvyfp/MJRpwmRFZ7isT4nb2a2UgKzjw8nyxGwVZINEl6gvtjsrsjNEWy68
	qXhO7gciAVGTFMTSEQdi9UHF39rKnP4fOz0X9PGbAUU/fxe+YjkPYfxEl6W2NxVcEPpIspQ/REh
	ZbAJft37znOe4WfcdqFe9GB0m6iGPZxLQBX+ujPBKjpc7nxJYB1rUcB6Ic4qFf8uF8ix4pK3tqf
	iJaPYn4KecZnW9/l2HKP0sSbcNLvUeKQH9LsNlzd4VawIBbmcC2yQGIZk3EnQ0vV8ubflD/zQO7
	jVgXemsfpbigcwerwEP3+AzvXlIEgs5twpFinPypMqCxTwAoNrDCwXmJ0ZpmrXpyOztsISWWrDW
	UfAs0wFUL/KumblFsuHyGJOuKAihwE967b3ISOnMkYsb6vARMPfgol2fqdCU4loakq/O1kXV+QS
	MEEOfcvj3BUcSKFm8OIoEGPpLxBvyB+dveGa2EX7U9PAz0GqRl9GpEVI4ChbCRhuOJfNwtSibBv
	nsN1QlySrrPyBBFFKJWzbMfMz17ScfSI80HdPuHBpDbujOYEtNAIateEra/wdQ83ZGmhhJMESso
	YHFLmX1K8cW2uu5jrhXsTPSxG7uoE7OQEtaKTY9fcV8kHBDBaSOl8w+5B55XxpGW7xEBPKbvlw0
	6RrDOZ9eG/IfHie8XKLVIFb46jYXkgA6T7/1a6jE=
X-Received: by 2002:a17:907:960b:b0:c55:f461:21f0 with SMTP id a640c23a62f3a-c56a36fb71bmr229088066b.30.1797546850135;
        Thu, 17 Dec 2026 14:34:10 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:09 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:06 +0000
Subject: [PATCH v2 05/18] iio: ABI: add power, current, voltage and energy
 attributes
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
Message-Id: <20261217-s2mpg1x-odpm-v2-5-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

in_powerY_scale, in_energyY_scale, the per-channel
sampling_frequency_available attributes for current, power and voltage
channels, the label attributes, and the indexed buffer scan-element
attributes for current, power and energy channels are missing from the
ABI documentation:
* Existing drivers already create the scale and label attributes
* ad74413r creates in_currentY_sampling_frequency_available
* rtq6056 and ad4695 create in_voltageY_sampling_frequency_available
* buffered multi-channel power monitors (such as rtq6056 and
  cros_ec_pwrmon) create the indexed scan-element attributes.

in_powerY_sampling_frequency_available is created by the Samsung
S2MPG10 power meter driver added later in this series.

Add them next to the entries they belong to.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 Documentation/ABI/testing/sysfs-bus-iio | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-bus-iio b/Documentation/ABI/testing/sysfs-bus-iio
index 83eb616862ea..5af98f25b1b9 100644
--- a/Documentation/ABI/testing/sysfs-bus-iio
+++ b/Documentation/ABI/testing/sysfs-bus-iio
@@ -112,8 +112,11 @@ Description:
 		a sampling_frequency of 0 is defined to stop sampling.
 
 What:		/sys/bus/iio/devices/iio:deviceX/sampling_frequency_available
+What:		/sys/bus/iio/devices/iio:deviceX/in_currentY_sampling_frequency_available
 What:		/sys/bus/iio/devices/iio:deviceX/in_intensity_sampling_frequency_available
+What:		/sys/bus/iio/devices/iio:deviceX/in_powerY_sampling_frequency_available
 What:		/sys/bus/iio/devices/iio:deviceX/in_proximity_sampling_frequency_available
+What:		/sys/bus/iio/devices/iio:deviceX/in_voltageY_sampling_frequency_available
 What:		/sys/.../iio:deviceX/buffer/sampling_frequency_available
 What:		/sys/bus/iio/devices/triggerX/sampling_frequency_available
 KernelVersion:	2.6.35
@@ -503,6 +506,8 @@ What:		/sys/bus/iio/devices/iio:deviceX/in_accel_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_accel_peak_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_anglvel_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_energy_scale
+What:		/sys/bus/iio/devices/iio:deviceX/in_energyY_scale
+What:		/sys/bus/iio/devices/iio:deviceX/in_powerY_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_distance_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_magn_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_magn_x_scale
@@ -1525,6 +1530,9 @@ What:		/sys/.../iio:deviceX/bufferY/in_pressureY_en
 What:		/sys/.../iio:deviceX/bufferY/in_pressure_en
 What:		/sys/.../iio:deviceX/bufferY/in_rot_quaternion_en
 What:		/sys/.../iio:deviceX/bufferY/in_proximity_en
+What:		/sys/.../iio:deviceX/bufferY/in_currentY_en
+What:		/sys/.../iio:deviceX/bufferY/in_powerY_en
+What:		/sys/.../iio:deviceX/bufferY/in_energyY_en
 KernelVersion:	5.11
 Contact:	linux-iio@vger.kernel.org
 Description:
@@ -1544,6 +1552,9 @@ What:		/sys/.../iio:deviceX/bufferY/in_pressureY_type
 What:		/sys/.../iio:deviceX/bufferY/in_pressure_type
 What:		/sys/.../iio:deviceX/bufferY/in_rot_quaternion_type
 What:		/sys/.../iio:deviceX/bufferY/in_proximity_type
+What:		/sys/.../iio:deviceX/bufferY/in_currentY_type
+What:		/sys/.../iio:deviceX/bufferY/in_powerY_type
+What:		/sys/.../iio:deviceX/bufferY/in_energyY_type
 KernelVersion:	5.11
 Contact:	linux-iio@vger.kernel.org
 Description:
@@ -1605,6 +1616,9 @@ What:		/sys/.../iio:deviceX/bufferY/in_pressureY_index
 What:		/sys/.../iio:deviceX/bufferY/in_pressure_index
 What:		/sys/.../iio:deviceX/bufferY/in_rot_quaternion_index
 What:		/sys/.../iio:deviceX/bufferY/in_proximity_index
+What:		/sys/.../iio:deviceX/bufferY/in_currentY_index
+What:		/sys/.../iio:deviceX/bufferY/in_powerY_index
+What:		/sys/.../iio:deviceX/bufferY/in_energyY_index
 KernelVersion:	5.11
 Contact:	linux-iio@vger.kernel.org
 Description:
@@ -2190,6 +2204,9 @@ Description:
 		Raw counter device counters direction for channel Y.
 
 What:		/sys/bus/iio/devices/iio:deviceX/in_altcurrentY_label
+What:		/sys/bus/iio/devices/iio:deviceX/in_currentY_label
+What:		/sys/bus/iio/devices/iio:deviceX/in_energyY_label
+What:		/sys/bus/iio/devices/iio:deviceX/in_powerY_label
 What:		/sys/bus/iio/devices/iio:deviceX/in_voltageY_label
 What:		/sys/bus/iio/devices/iio:deviceX/out_altcurrentY_label
 What:		/sys/bus/iio/devices/iio:deviceX/out_voltageY_label

-- 
2.98.0.rc1.299.g237ac43ce3-goog

