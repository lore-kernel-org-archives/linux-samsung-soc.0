Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797664626;
	b=p24uZzOqRe1OfohfG4DN7k5eV31N3PdN0iFhdz/Xai6wH+dDk+bScOHb3SeLzzVSoO9Y
	 y1g6yj7CW5njAj7iFZSTakpp0SWFdZXwEfnAM8gDs031AgVSzqmfTczepNjXvI3kpSeNF
	 OExCOnZoidOuImRl07AAGZirJWZNkYmj4I7M1AEUL2N0ZnTLp83yl1uuIMclVNpMyfXNs
	 A9ZVIDLgDDGvyTpnX688CQkP9jUqOrw4YjMy9XCyu8uHm3IBLuZwi/4ToRO3tlJtcFkzM
	 midOgBcuFYSnKI0rsg3Sp/b/Z1A3cWG5dJZGDhAVwcaTHTgqmBOIjK7JWtU7hjU1xNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797664626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VP2d0w+tQnMeXkYO3i4fBqwIuj6/hh5o0A9ODFK4vnU=;
	b=aW9mfaBkl36/htfkdh/pbo8S4RDrWzpJLOiMbi1+TokoQ9xTsPpQJtO6dxHcsOdOQdqp
	 a07lW9S3E5fSscMOA9tj93uek2Pc0fW7Mm4s+RETjREK2COvT9jwB14peBM/X0YtzRbT6
	 MLgh8BtACKNCizsz9+j4F5vwJ4w3qSFnEUXSN0/874NiIyMVIkBQXVViIDF25C6eB01CT
	 SYC9ttGHyLuoFtOfAiqdotuHmJ5SFpst4C3NEjQlMYI99O0+XxUQaip7+KAZRwFnek2JI
	 hvAHLqEuyFbqp1+jEXfiWSJRhm+m5u8pHgRf8Za3LTwxSZM1aLYpxb0sE9WczOkS5Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="cGG8ns/F";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49817606A32D
	for <linux-samsung-soc@vger.kernel.org>; Sat, 19 Dec 2026 07:17:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49817606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cGG8ns/F
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1546918f8f.1
        for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 23:17:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797664623; x=1798269423; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VP2d0w+tQnMeXkYO3i4fBqwIuj6/hh5o0A9ODFK4vnU=;
        b=cGG8ns/FUX3EohCrLpoWAbGVGkZm7ZHm7lG4FySDgbriz7mYMJK3ovg5M/NvXMnb6u
         Dv/Q0rHfCrTD7ET8FQkHHcNauXPYnc1920MzPQjFFV1nTGt1eq1qCjBrZpAax+4ibSmh
         2d2i4/nyIbOvWnHbu0wC0gtHanmfKI4ukLUkk0JRMZ0UKHDxdhv2xHf2GxIwRm8dpXYn
         g4hv0F0LtpHYw+9+PFsBCoqw4ySTRVXuHsnr26nvUMi2hTlm9pLgrb09aPSEi6bTj7dQ
         uSC8uBI1xdHd3pRYcxSdo8jiz5N3ZL6JzgJ/DNYKCHH73nHlIQblyzOxD7FgUwgCNBI/
         1HXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797664623; x=1798269423;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VP2d0w+tQnMeXkYO3i4fBqwIuj6/hh5o0A9ODFK4vnU=;
        b=QZ1JMAKsChJefIqSS9nmva+3pwbxGGLXKbGOarxBYkuNFFOIHikEDbIfMgsX1zGfLb
         w7sIIXnnNMKJHj6LJvnWtOi8YO7uB17LON77CRLG929UPFfBlcdJDvHDrvbC4bKcVAgL
         vJdVQsud5rDe3itMd+GcI5z5qQ4gD5C7FoYDnMESwQ9yHdjFTikgJnFqJzU8gU41HZIz
         ccc1O50rqyjGsh1trgeICaiuyfKvJuqTQsDZIur1wo6lq5h3Oj8GIWIybFsGpe5GNS9+
         zS3SwGIBBYnjYDYx8QpW5Hr4kTSy7JRTrsLZSO0dcx35Sks7NShvcy+m4sqnRHohLtjK
         8hCA==
X-Forwarded-Encrypted: i=1; AL+hErFIt3GP8AMNcYGwd08v0lHRrGNXkAbcuAdf2FXOnuXmS+hZ+co94Dos5wiLBtboEkT2+l7Q0vGeSMLWc12e+G3vlg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEHPJXD7q34j/mfcz14Mokcr0F8kzFEGmPXZzQ7XDprcM921+iI
	EDlFO0ADRAUjjhDTFBAswIuVGzvm98S3do8IHgq2bZtpOcBcRjqlu78vDnUBCSThyP8=
X-Gm-Gg: AZFdTZdbfThqIgUUxR7FU+xgqx6eJdLmng9aCmD6p0uvMqG8o06LL3bYaMo5dzHfAB/
	KhX9dnNiXotgGuV9J1GsjeqhzFKriXw87jbjur/e1CWDy59zUAp9M0qmNvkD1zl/RUSjahA5gk1
	3WXsoUbgCD6Otd9cNuI4EsxfKSWqiymuDeBQFvgDFgoEZgzt7OqX38+jFY3fpDCL87soK6szMAs
	AG42jfbXZYwNxJz7Q7jPCT3x84sgERODtFJ6c4jENSi/Un1W8GTctUVZ40LVzls/pAI8LetGSwY
	3pyjAZW/Bh+gI6U4jYi010CYWEoLGNaLT6nscCGJ8oG4vI+9wIf57cf7h++bKB5SAqvBP5LDyAd
	tleD1qoNNJlkiQG5V7aBTIqA6JjYwXxJqlH1ov6lc9Ja/DLul7taix1MNp/FYl96vXOJHB/UJ7p
	Wliexj5ERXFTAKmfOCXkyJuWtlORgIhOSOf/qpP3+uJq1RqSMTzLEpz1xR9klfUuGO4GSCFhYNI
	sg0RscGnM+bb2Olb1SfZXKrzYTFrHUEXp1/P6SD4Chh7L6tSpYV5C5DTNYUh5kKIEpumpqp8epw
	TtnHrFdDbIsSCoS8OqaimI/oeEVmR4O6n5f6QGn8wAtGkv9tRCSawqg0ZMgP
X-Received: by 2002:a05:6000:3106:b0:4a6:d298:832c with SMTP id ffacd0b85a97d-4eef6cd2beemr1020972f8f.31.1797664623159;
        Fri, 18 Dec 2026 23:17:03 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm1476730f8f.23.2026.12.18.23.17.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 23:17:02 -0800 (PST)
Message-ID: <b05d854c-7238-44e8-9352-5fab3ce94599@linaro.org>
Date: Sat, 19 Dec 2026 09:17:01 +0200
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
Subject: Re: [PATCH] MAINTAINERS: add google-soc mailing list
To: Brian Norris <briannorris@chromium.org>,
 =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Douglas Anderson <dianders@chromium.org>, Juan Yescas <jyescas@google.com>,
 kernel-team@android.com, google-soc@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261218-google-soc-list-v1-1-1f8ecc79dc45@linaro.org>
 <ayVn_tMn2vUQ8Z0C@google.com>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <ayVn_tMn2vUQ8Z0C@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/18/26 7:06 PM, Brian Norris wrote:
> On Fri, Dec 18, 2026 at 03:46:45PM +0000, André Draszik wrote:
>> A dedicated mailing list for Google Tensor SoC development is now
>> available at google-soc@lists.linux.dev, archived at
>> https://lore.kernel.org/google-soc.
>>
>> Add google-soc@lists.linux.dev to the GOOGLE TENSOR SoC SUPPORT entry
>> alongside the existing lists.
>>
>> Signed-off-by: André Draszik <andre.draszik@linaro.org>
>> ---
>>  MAINTAINERS | 1 +
>>  1 file changed, 1 insertion(+)
>>
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index 08f70fe7acaa..409e4e1b0fe7 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -11595,6 +11595,7 @@ GOOGLE TENSOR SoC SUPPORT
>>  M:	Peter Griffin <peter.griffin@linaro.org>
>>  R:	André Draszik <andre.draszik@linaro.org>
>>  R:	Tudor Ambarus <tudor.ambarus@linaro.org>
>> +L:	google-soc@lists.linux.dev
>>  L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
>>  L:	linux-samsung-soc@vger.kernel.org
> 
> Since we'll have two soc lists (Samsung and Google), does that mean it
> doesn't really matter if Google SoC stuff all goes to both, even though
> there's a pretty distinct line between "Tensor built on Samsung designs"
> and "Tensor built on Google designs" SoCs (and therefore drivers, DTs,
> etc)?
> 
> As a developer of "Google SoC" stuff, I don't care -- I probably want to
> see both. But I wonder if a developer/maintainer of "Samsung SoC" stuff
> would think differently about the non-Samsung-Tensor work.
> 
> Or maybe I'm thinking too hard. Information overload is the default, and
> everyone always has to apply their own filtering (manual or automated)
> regardless.
> 
> If we did care though, I suppose we'd want to split the MAINTAINERS
> entries.
+1 for the split, otherwise one ml entry is enough. The idea for a
dedicated google-soc list was to not pollute the linux-samsung-soc
list. Keeping both under the same MAINTAINERS entry defies that.

Also, google-soc is not a subpart of linux-samsung-soc, like
linux-samsung-soc is for linux-arm-kernel.

