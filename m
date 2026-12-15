Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349470;
	b=oKg5spxpZ2ga9sCRt8PN4RVffzG23gS37d2XmC+2fo3bsPlKv6fqvWDIOQ1LyxROMwEK
	 NFMO+f5NIEq7tsrUubgu62pS9XimHRsm4D1oJLMiJIsZ6SaWWHz4Mpr9/AeDr2o1RF3iz
	 fIXKo38whRDnEYnc21WRt8gW05Yb8sjbSZpUtArs8Sd2LQN5UycAfrAxl9qL4WKFzsDUT
	 fRhuvV/n3GoPOc8qUiOzXe8X8kHDEANBBd7qVLE4UwWeH4Jt0Ei8knaZT1XXE0kDFajYy
	 C2HcRDR5YxRlZXww7ztFKD8oO6s7mi5xe3TupUiyo3YcOw/oWUpjFkm7J9QPtoKQFXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=8ECsGyyHzIkHQtt8gXUCKBm9gHmDLnx8ILMtfI/HYdQ=;
	b=u2rB8+WHCvkjO/a9wE8kXBEzrJ3BNv7Ep/+hxAv5VCaIxKQZvMSXiRzIxp7QpMx639Tw
	 Fi5tf0C9pCy7gVOfpgynbzMuP1VebJuAOcap0i7OK5JmkaCt9HTY5PAZQOVjWrxejPUxN
	 HblclyV5Jm2PifTMWL3N6GqcxQVgzkk87TqyDiNRQ3JxricYNaD4TUpJIYk2XxjrJTwdM
	 KS8wPe56h0p7NrjFYN5Fwh/99jBGx+aUtEp6m4bGg5i7L8ALKAA/k3Eenrt/t6T0R27Io
	 wsaZ9mEGjEcEns7+c9D/huvVUXUdBnRgLSNrLjW1mqeo/VMvWP746whNuln8bPo4Fww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=K4ZfzteZ;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FDFA606A336
	for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 15:44:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FDFA606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=K4ZfzteZ
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c559e9bf774so128799466b.2
        for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 07:44:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349468; x=1797954268; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8ECsGyyHzIkHQtt8gXUCKBm9gHmDLnx8ILMtfI/HYdQ=;
        b=K4ZfzteZtCGhfEDaWBmfyVM/3YEOu31yMjkGla24Ly8uXbM05I8xf+u7+dHPKiyV25
         HRKJsqCw7kdwpYCoK4c+ZM3C6a58WAMV2k4ZR1wVhO1ahiQdhyu5hb5JFWfWpGkFeGvx
         TYPz7L5C6MKsg4RRdEzp0zBA033nQIcx3Zmq503HHuGqrvha3rMJqUrftMo53GtOiejl
         ArvgbpJhezi69bB/CGdPA7WDG+1t3yq0Ie07kL+jkdZNAYcMQxjcfqfqNB25WGR1LTSm
         KVkJECgL8riy5gTstir8yJOGgYZv8t6h0oIybvCoyWpMhliTLS4qPIDRGwpH5Bpu4n14
         zOVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349468; x=1797954268;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8ECsGyyHzIkHQtt8gXUCKBm9gHmDLnx8ILMtfI/HYdQ=;
        b=YRP/3NsXKjJ3/ecJ1vXhV/uU0cfdk+wZIMsfCSDHsdtdQiFHN1PlJbgzTjqXhMZpoD
         0TED8UkQU1m+WSGCGCH1qXKiXGQMSkGG6MoyWwNiRxgvQFcJiknwltHVzxJS2Vj77tVM
         fkp62u07FDFMeLV4lxlx3gKtvMR4l4oqKfxOqJruOmqLrmnghDb38FUZoLubqD2AmeBn
         hIPnA7Qwca22DkLiorW6g45wuUihBzmx36xF6OZllk5/3qzq57gB0+V5KfOG/nVCJhTH
         +hseaXIU63KRzmqN4uPjLVHKfQ6G+M2qtwIvOscY9exZY/ECRqD6qVlsN7/oVJr5kdkO
         Bs6Q==
X-Forwarded-Encrypted: i=1; AL+hErG6GifGU64XR4zQixIEhJsSJmCHR3z0HQZHjbUNYDannIMQFObsPXzugF0kh3SSOjmxVwKKkUdTTerWeisAUyjwMg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEdD4Vd31wTo5K95lnF6dzsJhaoRZmggknQV8cLAINFwv5GpKll
	vz9vwc48EEygN/h0TRxVWyaqpf8nS9y5Q8912O/5WJyicuOD1rX+2RPCk9aMNjHgb1g=
X-Gm-Gg: AZFdTZfyfQbxiwtpeccN9AvSO9QaEQzbhlO06OI1cMPQS4PNgfAjZoDPGygzYeoiuMO
	k0HL1igjNa16rQS8m0pSRMrmGyiNcJDNV5tzQcleePOucJJ1O8kkrJX0NVnJMQyAoNxAH+QJMdM
	U5y8GqG0ZPgDfQgusLKT4h0dCVLYMXR6aA07Mp694Uv3C2YS89XxQ2sRk4BsN3qIMpkrKvrwSbm
	MItsgAcDBAtz8jkQGIqAinW8KSRllWFPcNMU3o3DwvL0BWM4xQ6VR1BnRdqd5i1Vv52KzqFvc2Y
	A6OSxmqCM0wBCxAZOQULkkt05Y9AY7ofSnukBwrqqWSKif94GdtfnXVgwsPYfDYMB8sYQ6wVxBo
	no07Ms+Ht+bWOJqg+gDnL9qPRR4NWqEYQYfaExSZlypddKi+tm6fsCkvLTRTqBKW9yeXNdNgD9l
	/bQ1FTkD70V3ZHtz0CGUZvIr+i0uOKtKt2fYyD+HSGdTMEEp8soibXgi7n4QkwUkKL8eSliBVl2
	Vhu6A6HthMTiHWI049nCDIQvDA6KP115o0f5jP8Cje2IXIvv+LDqVl//DOOXaPzEwV6oT63AR8f
	LKwEzUiGfJ4Fwz36HImHD5UkVfW3qLBs5CPkfmJ5Z5JkUOo2QcJ3RRccXZU5WdzW42RSW4mSlRU
	VERpary6D5g5KncJasjV5M04pSkrLjzrPQI0uRvs=
X-Received: by 2002:a17:907:c389:b0:c52:5860:b90a with SMTP id a640c23a62f3a-c55f39d6a90mr771888166b.49.1797349468495;
        Tue, 15 Dec 2026 07:44:28 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:28 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:16 +0000
Subject: [PATCH 06/11] iio: ABI: add power, current and energy attributes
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
Message-Id: <20261215-s2mpg1x-odpm-v1-6-4e28d6b77caf@linaro.org>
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
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

in_powerY_scale, in_energyY_scale,
in_currentY_sampling_frequency_available, the label attributes, and the
indexed buffer scan-element attributes for current, power and energy
channels are missing from the ABI documentation. Existing drivers create
the scale and label attributes, ad74413r creates
in_currentY_sampling_frequency_available, and buffered multi-channel
power monitors create the indexed scan-element attributes too.

Add them next to the entries they belong to.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 Documentation/ABI/testing/sysfs-bus-iio | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-bus-iio b/Documentation/ABI/testing/sysfs-bus-iio
index 83eb616862ea..3652afe64ebb 100644
--- a/Documentation/ABI/testing/sysfs-bus-iio
+++ b/Documentation/ABI/testing/sysfs-bus-iio
@@ -112,6 +112,7 @@ Description:
 		a sampling_frequency of 0 is defined to stop sampling.
 
 What:		/sys/bus/iio/devices/iio:deviceX/sampling_frequency_available
+What:		/sys/bus/iio/devices/iio:deviceX/in_currentY_sampling_frequency_available
 What:		/sys/bus/iio/devices/iio:deviceX/in_intensity_sampling_frequency_available
 What:		/sys/bus/iio/devices/iio:deviceX/in_proximity_sampling_frequency_available
 What:		/sys/.../iio:deviceX/buffer/sampling_frequency_available
@@ -503,6 +504,8 @@ What:		/sys/bus/iio/devices/iio:deviceX/in_accel_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_accel_peak_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_anglvel_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_energy_scale
+What:		/sys/bus/iio/devices/iio:deviceX/in_energyY_scale
+What:		/sys/bus/iio/devices/iio:deviceX/in_powerY_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_distance_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_magn_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_magn_x_scale
@@ -1525,6 +1528,9 @@ What:		/sys/.../iio:deviceX/bufferY/in_pressureY_en
 What:		/sys/.../iio:deviceX/bufferY/in_pressure_en
 What:		/sys/.../iio:deviceX/bufferY/in_rot_quaternion_en
 What:		/sys/.../iio:deviceX/bufferY/in_proximity_en
+What:		/sys/.../iio:deviceX/bufferY/in_currentY_en
+What:		/sys/.../iio:deviceX/bufferY/in_powerY_en
+What:		/sys/.../iio:deviceX/bufferY/in_energyY_en
 KernelVersion:	5.11
 Contact:	linux-iio@vger.kernel.org
 Description:
@@ -1544,6 +1550,9 @@ What:		/sys/.../iio:deviceX/bufferY/in_pressureY_type
 What:		/sys/.../iio:deviceX/bufferY/in_pressure_type
 What:		/sys/.../iio:deviceX/bufferY/in_rot_quaternion_type
 What:		/sys/.../iio:deviceX/bufferY/in_proximity_type
+What:		/sys/.../iio:deviceX/bufferY/in_currentY_type
+What:		/sys/.../iio:deviceX/bufferY/in_powerY_type
+What:		/sys/.../iio:deviceX/bufferY/in_energyY_type
 KernelVersion:	5.11
 Contact:	linux-iio@vger.kernel.org
 Description:
@@ -1605,6 +1614,9 @@ What:		/sys/.../iio:deviceX/bufferY/in_pressureY_index
 What:		/sys/.../iio:deviceX/bufferY/in_pressure_index
 What:		/sys/.../iio:deviceX/bufferY/in_rot_quaternion_index
 What:		/sys/.../iio:deviceX/bufferY/in_proximity_index
+What:		/sys/.../iio:deviceX/bufferY/in_currentY_index
+What:		/sys/.../iio:deviceX/bufferY/in_powerY_index
+What:		/sys/.../iio:deviceX/bufferY/in_energyY_index
 KernelVersion:	5.11
 Contact:	linux-iio@vger.kernel.org
 Description:
@@ -2190,6 +2202,9 @@ Description:
 		Raw counter device counters direction for channel Y.
 
 What:		/sys/bus/iio/devices/iio:deviceX/in_altcurrentY_label
+What:		/sys/bus/iio/devices/iio:deviceX/in_currentY_label
+What:		/sys/bus/iio/devices/iio:deviceX/in_energyY_label
+What:		/sys/bus/iio/devices/iio:deviceX/in_powerY_label
 What:		/sys/bus/iio/devices/iio:deviceX/in_voltageY_label
 What:		/sys/bus/iio/devices/iio:deviceX/out_altcurrentY_label
 What:		/sys/bus/iio/devices/iio:deviceX/out_voltageY_label

-- 
2.56.1.987.g2ec0ab4260-goog

