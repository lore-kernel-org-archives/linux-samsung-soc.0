Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740811;
	b=yrRrFohUEIjtrq8jq9qBU405IffHHXYiCHhb4f6YIrXqN/qCwsyqybqumKURWJ2x020H
	 /HWrIdQcPzfIM1+rG1Dk2T5bYZE031MjlJY6/fBQ5x3fvx8Dq+7SRZrE+R6LauQCBrewB
	 xtuH3ogkgacbshbVsGOuw1IUQq3Fio6r2hM5QDqwCDPq+KnjSiYQCmARhb8RcVkyAZ42E
	 8dqdvYW2KiPuyUIppby0HYSS/Ge5LBkVAWOYLp8aD5bF/YM7WTk5SPnW3Wt+tBLqmtS7+
	 LjCpCQy+lq/hmRIxS63zGjinK4iHn55QMvoS/D8sR3yshW4laCKayGWd+fN5YbOMkfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=uJbAuAU2q5gE3IyNvCwdjdxC2m5tvA0UOT3VKa7vGpk=;
	b=TIii6k2uF1qnNenIJDIjFN77cjn5gpI8SmJpM2WY9asBxq7J9dQ/Pfl+WCzbKKWPrKsl
	 4vRKegfZbQ5Yp6eI4lTZ173Dv3n40wE18LHCuvCp4WkBzkdOS8nex/tVv+c0dGP0u6gKZ
	 rs2D+8Zi9wbn8QcJ3UgJ5oFKTjZB/86Vqei9dj+R4BNWwU06hldT0U+0Bg/oEjhfrTTgM
	 HheygUloQP1yPYPRhvamSF1rgAV7SePxG2FbjfYDZh34Gj9qusHKHFiWOa5Td48mLB3j0
	 HE3lzSbQrtYCjBWnms5OnCaNd3/ZNYv9Z3Ha5z3FqZUQq9r5gCz+iz68nA48/KZj9Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fSwXdIQA;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 441FD606A32F
	for <linux-samsung-soc@vger.kernel.org>; Tue,  8 Dec 2026 14:40:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 441FD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fSwXdIQA
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4aa5833c263so3338613f8f.2
        for <linux-samsung-soc@vger.kernel.org>; Tue, 08 Dec 2026 06:40:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796740810; x=1797345610; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uJbAuAU2q5gE3IyNvCwdjdxC2m5tvA0UOT3VKa7vGpk=;
        b=fSwXdIQAtuVnELqmGk0sKogh/Q/VFkZrTEn0eT/rBKPy1hWRNlSo4nWx1Gb4tfy8X0
         6w02f4WPjm4I9uEDdtbrXEnGfS/BapQL0D5IoIgUQxRjMDNBTrCUSEudGu3TJYyn60Cd
         9fdWg5t8KuU0F0Bci2bjvPrP3eP5bwtdiRAf3ot6WoYIMv7BwpSXRayE1iNQbsQVSlgs
         OTC1pUw/2UHCkv2yFXGrVTQkboE0nxJF5Jz7OiEm2NXAL+nWaEgVJQVQutRBb2wkFXuP
         G+Z44ZRzioXeXy4YmyOlLUcffDFypys9bQmt1Lxusq7mCkLPt9xZ4G1TDP7QgtZwdcfi
         1i1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740810; x=1797345610;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uJbAuAU2q5gE3IyNvCwdjdxC2m5tvA0UOT3VKa7vGpk=;
        b=Lq61n/avLawNcRR4vyABk4dsVWmOPZNAV0EISzdVH1buXSCydqF4YA1Yxa+7IG6r1/
         RlBgl38FzxmicF9zar9eF847hvMR3QLBqQaXlq4ZwEykAMn7OGntDj5H4q6ciCruPkks
         8sq1npTglf64KKs35HBFDuV2w7TAZ4DGczZYXeEnTubCzY78dy4SQTUUvcCzibF219zt
         UlqXVvvfJwCO4naKCQOLpOuXE8mzBqJ2Nd3jzV5fqKWhGse1sMF52pBQ2v3cYGr6Y21N
         AryI3V57jcnfqB6oXrDfXXkCp1eAxSEscc/lE/qpfeswcZapqNeAIvJC9ljejDy6MJhW
         S9ww==
X-Forwarded-Encrypted: i=1; AL+hErGhOPmGiWqiShcf1rtQpwOeYUsJWGzn2RAHC4SGNvvC/OAuESpdLK1ezpOyq4+KKmE2TkqvZeRmCf4hCeiTbnK/zQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uE1o3wLfy+NYlDnqfxQGRxE8pjSqcoUUDE3gqR6Dp5tiD720K7O
	SYcz3k+RPNy+e7V1iDKYKo7hMs24wat1h3/UTT9KMyaPU6ob+4wIg6vuODjwSdCitjs=
X-Gm-Gg: AZFdTZeJLVx3uY6myxFMJo7xYR1qRygqaR+Zzy6W8Z81i9NcoQlvgmQ/asprL2BLOiB
	75Kz3UCT/h4c7/MEZbXsRkC6cHV9GXb6msRquS0zZxxZlaabRyOtf4gxbbJu/o3IUNO8cPxqG0M
	60XYT/B+E7WQVmOlr0eCHDgCHSRxXX3hf23U6CdEqj9iGy/TXm0eBPFnCqV8XaGu9UpAQ2dzwXh
	33pC406ugjWHmfFn03rjdnFWOuCjsz6oeqNGwF04grRTMAwHB8eIyFiaF0Iwn0aJPdFyusnZ/x9
	kOAb2vlC5JPPzxGL8mP9RaGYd8MSWjt4Fy1RLNuhjn3hemkZT5I8T8PEdZ/GtqieXwBeyhAxOmP
	M0wTmbeTSJ7Yqyy92RlH39xRWahhrLMcGFkxQI1sT5BjXdKdedRGrJt1epkPNwqK8Jiv04KNSCE
	hLY6KkE8jAoXO8JU41kiCdY+YtIB0AeVLf1LIyQgiEJddDUr5SnDNO9rGUXzz3MBQzJCn/Kl1A+
	mV97fOpPyCeuSPUDGaWMkqxutJ2BDqtWXopkrf5gwzqlPkUnl6ZbgvUhK4P/1LGifhTkiYtV5SH
	Pklsy30tmGU0hLrTTWz8Yyq7tnDlLmdrCw3B+2uORu0Y41bniB13kHmcCXZkFW1RQd5kq1yDTcj
	3rQUxr5jxSbakq4Lto0bPN2Y9FpeSCd4eUEU2rbUOiMpmmSp8mtL3oO/hSdBvs+R4r72dpWdfyy
	p3u0dN
X-Received: by 2002:a05:6000:2b94:b0:4a6:a704:4b72 with SMTP id ffacd0b85a97d-4d1eb03039emr17267495f8f.35.1796740809578;
        Tue, 08 Dec 2026 06:40:09 -0800 (PST)
Received: from localhost (cmbg-19-b2-v4wan-170160-cust746.vm17.cable.virginm.net. [94.175.82.235])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e11fsm32681115f8f.51.2026.12.08.06.40.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:40:09 -0800 (PST)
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
Date: Tue, 08 Dec 2026 14:40:08 +0000
Message-Id: <DNFFGKACNXMY.1WNINM6YF719M@linaro.org>
Cc: "Tudor Ambarus" <tudor.ambarus@linaro.org>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Krzysztof Kozlowski" <krzk@kernel.org>,
 "Alim Akhtar" <alim.akhtar@samsung.com>, "Peter Griffin"
 <peter.griffin@linaro.org>, "Sylwester Nawrocki" <s.nawrocki@samsung.com>,
 "Chanwoo Choi" <cw00.choi@samsung.com>, "Stephen Boyd" <sboyd@kernel.org>,
 "Brian Masney" <bmasney+clk@redhat.com>, "Jerome Brunet"
 <jbrunet+clk@baylibre.com>, <linux-samsung-soc@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <linux-clk@vger.kernel.org>
Subject: Re: [PATCH v3 1/2] dt-bindings: firmware: google,gs101-acpm-ipc:
 document Exynos850 compatible
From: "Alexey Klimov" <alexey.klimov@linaro.org>
To: "Sam Protsenko" <semen.protsenko@linaro.org>, "Sam Protsenko"
 <joe.skb7@gmail.com>
X-Mailer: aerc 0.21.0
References: <20260929-exynos850-acpm-firmware-support-v3-0-473a69fc8a3d@linaro.org> <20260929-exynos850-acpm-firmware-support-v3-1-473a69fc8a3d@linaro.org> <CAPLW+4m57BbhsuVaJb382af6b9Ek-raHoftEO9m8z62Z=DEzkQ@mail.gmail.com> <CAPLW+4=gpnHSSdZ1SWaYz4L_U12vo-OTwUvEYCt=SOSexJw+Gg@mail.gmail.com>
In-Reply-To: <CAPLW+4=gpnHSSdZ1SWaYz4L_U12vo-OTwUvEYCt=SOSexJw+Gg@mail.gmail.com>

(adding Sam <joe.skb7@gmail.com> to c/c)

On Wed Oct 7, 2026 at 1:27 AM BST, Sam Protsenko wrote:
> On Tue, Oct 6, 2026 at 6:47=E2=80=AFPM Sam Protsenko <semen.protsenko@lin=
aro.org> wrote:
>>
>> On Mon, Sep 28, 2026 at 9:11=E2=80=AFPM Alexey Klimov <alexey.klimov@lin=
aro.org> wrote:
>> >
>> > The Exynos850 SoC incorporates an APM co-processor. Communication with=
 this
>> > hardware block is done using the ACPM protocol, which handles IPC mess=
ages
>> > for clocks, power, thermal management and PMIC control. In this
>> > architecture, the ACPM firmware running on the APM acts as the central
>> > supervisor or arbiter for shared system resources, handling requests f=
rom
>> > clients or agents such as an OSPM. In this design, the OSPM is one of
>> > several clients or agents communicating with APM.
>> >
>> > Dedicated compatible string is required for the Exynos850 because
>> > its firmware utilizes a different initialisation data base offset
>> > (0x7000) compared to the existing GS101 implementation (0xa000).
>> >
>> > Additionally, the ACPM firmware implementation on Exynos850 does not c=
over
>> > all clock management operations (such as clock rate reads over ACPM IP=
C).
>> > To allow the OSPM to resolve rates for these ACPM clock IDs or sometim=
es
>> > called domains, add 'clocks' and 'clock-names' properties to reference=
 the
>> > underlying physical clocks.
>> >
>> > Add the "samsung,exynos850-acpm-ipc" compatible string, binding define=
s for
>> > Exynos850 ACPM clock IDs, clock property constraints, and disallow GS1=
01-
>> > specific PMIC child nodes for Exynos850.
>> >
>> > Signed-off-by: Alexey Klimov <alexey.klimov@linaro.org>
>> > ---
>>
>> Reviewed-by: Sam Protsenko <semen.protsenko@linaro.org>
>>
> By the way, we discussed earlier the reason for ACPM clocks:
>
>     "PMIC might be controlled by different masters (cores), e.g. when
> Linux is asleep and doesn't control PMIC via CPU, audio co-processor
> can still be up playing audio, thus it needs to control PMIC via ACPM,
> which in turn means some clocks have to be controlled over ACPM, so
> that power supervisor (APM) can decide how to handle/arbiter those
> requests from different IP-cores."
>
> FWIW, I think it may be valuable to have this explanation added either
> in the bindings doc or in the commit message. Otherwise one might
> question why this whole ACPM thing is needed at all, as we already can
> control those clocks via the regular clock driver. It's just a
> thought, and can be done in a separate patch later.

Thanks. Yes, totally agree that it is worth mentioning.
I'll update it then.

Best regards,
Alexey
