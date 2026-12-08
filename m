Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746656;
	b=WcVai1eT/4KiNFkQXP5jGF0N7PrwG6ok8w3QlbgaaDHgaQpVT6Njo7Kz3naMEI9nxeP/
	 MfApQ+xutptGiVZzMWN0ux/gb6uVLn3kYUne9DXBPaQwGVq7J+WdRHaxndzKRd/oB5G0f
	 M2BZPHJ7Sj22Q12oSBmAXl8pOxOZcvPAVzFPtlLl+j1c8BkAlfJ1WUNVq14Phj55Auv5d
	 W6VdBjmxq3aPV4Qp9Fe9fsAkZ/iiWwePBoh5POrbIE25UI1PDTfh9w3JxvM77u0a2f5UF
	 3xiXpJnDaY9uYeADBlNo3NUVbZ776CAGkUZdkHFND5Wpy8rbtP+Jm1MpLwyjUDavgIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/sK5zzkdKagvDiQg4CZPjiWskQLlCfcj1saUYU2q4UQ=;
	b=2EHvHengSU5sEJbqPidmZJEtZoAImpaUmgaDlkoIm1+vWnWlJ1ZzoRu4oZu4PZWSfv8k
	 u1nRAdvOhspcxvXyF261SwSlH/iyaaK0uWaWSmPUnfb497QbItDTvMoWeLdxRdi/gb/Hn
	 2KUQ/iUR2K+1141y9AxZkCx+anNRq7ZK0t99m8UmlyquUYXzkOkQemIcLSYGOG5WtK1ii
	 4nLRmh04MdBWPIrtoTPHfmyqVSAsX7eyoYUSIYBeX6tFhztKozNaeb9hidtIr0ZZy3IAg
	 m6e2tlM3mEMo5LIfUU+ipRjJD7zZlAREeyh7RQVAa1fxMbtC5eCaz9nYYfOwpS3VZJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VUghejef;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 582A3606A32D
	for <linux-samsung-soc@vger.kernel.org>; Tue,  8 Dec 2026 16:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 582A3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VUghejef
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so12439f8f.3
        for <linux-samsung-soc@vger.kernel.org>; Tue, 08 Dec 2026 08:17:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796746655; x=1797351455; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/sK5zzkdKagvDiQg4CZPjiWskQLlCfcj1saUYU2q4UQ=;
        b=VUghejef25GYbULR2a0E8QwhCeFKmiF0ZFgHnKviy1gR7fSG4NZyjT+vI5iANOEOyR
         e1/L1SdPbYnO00B1JySvJ0r8YsskTGwwR8P7txS8vNlb8/yql2oTYdvMqwnu/c0Mzxvj
         haeYTqsB4KsPeGNOpB3hJjyQhkD35M5vbBUgAZfsSpXNumv7LLo7SwzZdESWu+nm3OwG
         qQLSDV8eN/2eg0jjpa1FqngIEJp7CIDJaeA4IO5CNr5ACwVDk0AtfbfKrA/qTOLrTqXK
         1lLgHW39YCh2XR6OQbExtTeGBlarLCqEtRCXKsC3H95tunk9x5gotUd1hTtbRuavg7N3
         +U0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746655; x=1797351455;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/sK5zzkdKagvDiQg4CZPjiWskQLlCfcj1saUYU2q4UQ=;
        b=y69Sebzea3uchdtBrZ2ejrTKfP3iUQsLT/16ArtWKmdpAxpc1UG7wmyGP9VD6r9edp
         YYeszs8FNE+nK9M1NRuGk/O8eiyDCE4/NhBz9l+rqqvrxuwapPGpGKVxN3w0YjrvwYOs
         nZ7GaUkXnVB8zChBrc9Vjm5wlN86ZBR3IZkQlJPvHgJqbLBn5J3d4oUTyz7LmBZb7del
         Kz5j5j+VTGI3Ra1LTjpWgC59a0V6EXzl3FWsYspKudA9hkRHbQIsnBcQCwpp9T3H7yCF
         B2kkQrnxcJZrB+qpwIh2CJsGtYDP/iSpN7aK1ShjCJZjmdmi2VsXCKvXTYclLhPBxCPc
         gKVw==
X-Forwarded-Encrypted: i=1; AL+hErH4SaOF4DgGViCU0H9+c8tWIU5o7bcoCJNTO+0NAuwTtp01Iy7HmEgHC/6YdbuTe4e1UBEKs8nP/D9AAOVCzWDVxg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+tnKASI+tSLJFfupHUowNbgU1QCKeryzVx9LuD97YAqeeGr/dw
	54MPlCaq1toAcEeQfkySpXIzCRQVOB8mk1/2ppuXEAaxDwxv/btCbJ8LX2j0xUPaMPE=
X-Gm-Gg: AZFdTZdP8DnfPBqgfGxjt1EhObi05nVZKUZnmlM9shfi78Y3Rh2NKFEh70E9ebEwSH1
	j5bG8KUnbcuh7YDTRHKNQ4OK6W/d+p+rjknp1JytdUZ6purNwThyuHb5TTzpQibAvETWgu3V0ff
	dKs3jzntfY53Pu+KlrYEOzwWzjnDH0E4mDvbHq+fjzWClkiqB0FTmVfg3jgbd2BaHGcWxzuq9p2
	+sR+hJx83eZ5rZeUtps/G4qZaWtKUmSRL3r0KPEPpFohMSEf6YiTcJrL4t4yeoiTtXmeUYKnKzq
	EXq9I5VTRI114FyFeQ1EagSeW2nGuKEwDq2Joc8d4+94qGac0yPmD+gTjVRNMLqdUGJKiTxOXUE
	k0sAf36jflRYQWolukkdWXvDDenedt6cY2wTYwLYiyU+ZMe4ZPVii+q8D4tcpmwFZGwzspO7Z3S
	VywULmah/r0dRTLtFeA8jqK8/tSbiNIdCzeMPg0bJMPtFO3ueBk6MaScDCOqeIIRAHBUVKF7thb
	NUulrgx12dMWclo6GQjDPqz0dlsEVArZV6a0ZKqewsyS5qpY7Mc6Th6OENI5YEbZDqtU8NhYmBA
	/G/hF0RxUu45hf4AtqSNofCweBMs2r+Q+8eyN5dAL8Ensz0uUTPjlQpNsA==
X-Received: by 2002:a05:600c:840d:b0:4a1:fbd2:f689 with SMTP id 5b1f17b1804b1-4bbeb8bc0f2mr345400195e9.7.1796746654622;
        Tue, 08 Dec 2026 08:17:34 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078c209asm74705215e9.1.2026.12.08.08.17.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:17:34 -0800 (PST)
Message-ID: <f89af442-982f-452b-ba09-ee7b1ed98a96@linaro.org>
Date: Tue, 8 Dec 2026 18:17:30 +0200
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
From: Tudor Ambarus <tudor.ambarus@linaro.org>
Subject: Re: [PATCHv3] thermal/drivers/samsung/acpm-tmu: Fix spurious CPU
 throttling
To: Christian Loehle <christian.loehle@arm.com>,
 Alexey Klimov <alexey.klimov@linaro.org>
Cc: bzolnier@gmail.com, krzk@kernel.org, rafael@kernel.org,
 daniel.lezcano@kernel.org, lukasz.luba@arm.com,
 linux-kernel@vger.kernel.org, linux-samsung-soc@vger.kernel.org,
 linux-pm@vger.kernel.org, =?UTF-8?Q?Andr=C3=A9_Draszik?=
 <andre.draszik@linaro.org>, Peter Griffin <peter.griffin@linaro.org>,
 Juan Yescas <jyescas@google.com>
References: <20261125173959.2198116-1-christian.loehle@arm.com>
 <CANgGJDp02H7-wLv6DoaPMeiy4UvDUC2nvSR=+mngEZ+Z4Hqgog@mail.gmail.com>
 <2162b02c-642a-446c-973e-ca80607da294@arm.com>
 <CANgGJDrnH7R9aTXhH-nj710OjwNcUTfpxE7eWGSP=9a3eoUnug@mail.gmail.com>
 <4adc1712-3608-4fd7-9eba-79b129c67b77@linaro.org>
 <d5dc9289-12fd-4827-8d94-59e97b338f41@arm.com>
Content-Language: en-US
In-Reply-To: <d5dc9289-12fd-4827-8d94-59e97b338f41@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/8/26 5:36 PM, Christian Loehle wrote:
> Do you want me to amend this? Or is fine as-is?

fine as is, thanks! I gave my R-b and T-b tags.
Daniel will consider it for next when he gets to it.

Cheers,
ta
