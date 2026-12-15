Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342123;
	b=V7LhPgqdEyazjQSoVNXNev3nmPwkxX/TdzXb08XG8EgUyDKSMX4l31R3CTxiJ0uwEh4r
	 kGuxTLilCQFh3Ai7KVVitQwNlyD/mIQSpHVAbYujoJlA2/jfZ23gBH2yXBPchWj22xCQo
	 eSRy25SR25aeLkoUo3pYLVwK0VzeoJimKZgZJE18777ffkAKsQbnYQsZmxsxEeyUjx/ky
	 obc8OZ3xuqy6do2Gj32PrHVM7GgRNKeTL7dM3h/v51Y3xFTnrOKLpMw57ghRQxtKLSqLz
	 DovvQHijJuA7UIKeqt5PN7L/iyWwvaUnY7UcdJfLZU3fvrfdJIiW3UgpiUh0/ll+ApQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=PKJG5j8fAxDJD6zpPO6jaGDNK7HKBgmi3KWhTS6+3Vo=;
	b=u9whiX0IWxNOvzTPP95eUCM/LbDZldmMD3zaBpU96CxXLY9Beav45D4bSutOxBJHdkH4
	 pZRw/EJLsH7uga1ILDaqcANk7OGOU+4BV96iG7FmPn/Si5W2wlxrqY7gRtk5yVAyDVN2A
	 3gHck8xBnPdjlMtK1May6YYdof4UdCmei1lKZ0268JE7O8EmhhCPjD+B8RRgjGc8okyfe
	 ZTikVPX5BgzR1UVfwMIfnH3YLnz0kdo1BjeKg7h/XqPin5wsBq3EKPlKblMEa+c2vcsUZ
	 xBOXurAYCbywNeDbvNr3W4GwxV31rsx5mjyEWJR+Zc7DbdVZcoTi/WJBVY2Uf23dP4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E9NfSiOQ;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41FFC606A31D
	for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 13:42:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41FFC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E9NfSiOQ
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so9911825e9.1
        for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 05:42:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797342121; x=1797946921; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PKJG5j8fAxDJD6zpPO6jaGDNK7HKBgmi3KWhTS6+3Vo=;
        b=E9NfSiOQzcFnVma1p9/b+7MDaOinqt737xyVaiuOt8MkI3LcPWFT13aZ9MrAOK3bUT
         uNu4dx0STqI6P8vhoKyQWJBNzgBuxl6UpD8/7++5N8PbS5gOJY6XbA6VLrq1+oj6LBWQ
         dbCNarByFicnY302QBZyKONSDI1lArMcs+8sxEZQ+I3dLYZRjJcF3LYLLVg1PK02moNv
         l5MfjxlfbCS2JHeH+UdBqcmyJy1XlDRoTw7viaqZZ0xciXJ/NIAqsU1XmMAodC9Yw/pN
         D9dcf3KoNpEeOChp3qe6WCgXosQQiZOI5vt671nL8ZS59sG50rORIcQaLVy9QarGA3R0
         5lWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342121; x=1797946921;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PKJG5j8fAxDJD6zpPO6jaGDNK7HKBgmi3KWhTS6+3Vo=;
        b=gz3OGcNCyzqdHOod5jbJim52RWzH+zD8i5pC8MMKVL5kizpCuyA3bsDNxvbM8LroMA
         VGy/M1o4TVQQwadVorP06x+StovLHaJQdYhkpUcxckWo6rN5N8857cs2KVnGGdC4jNIO
         XSk3rtlwcgqatXkvPTSMiHVfG4fTZrGAu0lLzKNniUMaWuz9ZPFh5GW4FUIw2j9JAiB2
         MPfJP2pBYskxdNnJmZ4lpTMlwr3HCIuyNYjogvqmeDUQ5E6JYJUvgtIwCAMsFijbSDJE
         +biNKQ+aLR60UwLRsiLDQ+Zobg28U3zkZpQgizNVx82EpOlAjHT/QxAGS2EE+Q32pQdD
         Eo3w==
X-Forwarded-Encrypted: i=1; AL+hErGPvTY7wwsthFkaLskX0LOTBG57Hw3FwtYCAvj/hA5OvIsbZan4LZUWLoXr9hkM9VmxYpU32GBDxZHS7TXpcQpB2w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEdl6TIBfrqbKn0J48loM8ron3TVHsKJnx56KtUumlbAuV0p3l0
	dNdu+Ad/Sx65jRdgfGjSkpmgPefJhk2iD0pIzq4rGRyBqCGMl4k9papBQEuIK7/uXpE=
X-Gm-Gg: AZFdTZfnul/7Bmro4S9cEMQB/LTkyfgwWuIIlB89k7pMlEWAxJURHUWXZ5tc/jYmXle
	4PF04XUQsiyyWApQNErF+q/zUGg1tO/JDXWhAol015rbksO6xFMK6ibViopTu1eicOmhR8LCGAE
	QxfMqTmrtNfo3d/swdhQSfpw8fKLthcZEBStEt70VYOLwWXr6Y+86YPNgDti7pDFxgBvttPkPaI
	H8TthUGPkuKPgh3YglQ/ckg9iNCUQj+Ccu5uaII9gt2J9IoNEvyIci75ZtWVj251PhP46F1BwXX
	2+Pa5gcMlsSlC9otPg51PbeO2/CEQA8zs2R+OItHZRRTUikKFDXxag/jF2Enr4+LERQGcKfP1HI
	aNRJ9eyyB2VmayfQgMmjWRHovanVBh4DwPN5aULQwpxUQpcqLtQsHE5BMXbqrPv5xy2X5yjtdLD
	bK/dhP3yCp185VU4y+6DRBHCktm2Nls0k5ccG4qhM3B6HKpqymD5q1lnrMlvRNpm9ou6pJoYcbA
	Tk/NKj6h++/ROwIySBjl+f6VhsZzI1f5uj2oAjLK2fNryDAFqBoA4txDsXdwUvE5xiiZFfvDmQV
	4KeUbF0DfCNdehN1ux8Nyc331gbDgY0rmLTDzHCvXWhekG50xLqRkIHdp7s=
X-Received: by 2002:a05:600c:81c5:b0:4bd:9136:4190 with SMTP id 5b1f17b1804b1-4bd9136433emr9092345e9.11.1797342120676;
        Tue, 15 Dec 2026 05:42:00 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b559fsm71511585e9.13.2026.12.15.05.41.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:42:00 -0800 (PST)
Message-ID: <ec68bad8-6c04-41bb-a7e7-b7e3d620248b@linaro.org>
Date: Tue, 15 Dec 2026 15:41:58 +0200
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/7] firmware: samsung: acpm: add TMU set_hysteresis op
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>,
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Alexey Klimov <alexey.klimov@linaro.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>,
 Juan Yescas <jyescas@google.com>, kernel-team@android.com,
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
 <20261215-b4-acpm-tmu-irq-storm-v4-2-46402d9fa4d8@linaro.org>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-2-46402d9fa4d8@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/15/26 2:57 PM, André Draszik wrote:
> +static int acpm_tmu_set_data(struct acpm_handle *handle,
> +			     unsigned int acpm_chan_id, u8 type, u8 tz,
> +			     const u8 *data, size_t len)

nit: const u8 data[8] would match the ops prototypes.

Fine by me to go via the thermal tree, but I guess it's
Krzysztof to decide:

Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>
