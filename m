Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798534755;
	b=agl/UOZCdHUjO+KKM1tFa0dbk55vmVPAvpSHLp/xcIz5iu4lEhk5j9OeSQUk20rma+x3
	 7GiqqZnDSZUQkmpMUWqCj+pr58PZaVi+c+cKwrQtFK6K0zuiHDL+KpYxu6NW7p6T7ipGA
	 K6c0kPdLDKso1Dp0puBdhZ15sS1KT0MJWSe3cTeXkjJWo11nOlolC//100hfH4IEhqbhD
	 /0h6UUMUAm4CozHf04mjRg8I8zHXuA6NiOtZzVxHP+p48TUyHwfMb47lMv1yOSYAbC7zU
	 kdVj+STTlVoMWZThbA3Oav76LRiZMIHj6kIT+MwVX1TQUU74mvgPidnD98eJxz2DMsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534755;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=tsSL5VVqZsjiq6/hVKK1MtAT7mKRRwBvsUJaUE2DwII=;
	b=oMsft3Lc9kNp5VnfLe9SMz1S7sXcYaRBDlIu3k6boGablCfZMJViwDWYTdsJxwz5gejI
	 rlF3FZyUqbtm18Yo70aY19usPenFvVrCVEQkU7QXdnpl/uv6D8UxnQidQdI2Nj9u1yy2P
	 fQshH9wYkuDXt+KkcKaj/9CZ32Z+f7JuND7VXWG9U/gDXbifbIkFaUyNM0C2JMvoktA+j
	 8IM2fh7FlAAiop9lVdGG/vgUvu+DJIeckxmekw0c0mqg0Vo351ur2aGb8EV9144WZU+JN
	 9EqaMf9j8ra2/Sgn0Gw/t90IFX5RoDEiyIn2cOFUHxR+oPQgbgnzTMc2cAxhoSWun7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gUaoyHLZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B03D606A31F;
	Tue, 29 Dec 2026 08:59:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gUaoyHLZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D36E1F000D9;
	Tue, 29 Dec 2026 08:59:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798534755;
	bh=tsSL5VVqZsjiq6/hVKK1MtAT7mKRRwBvsUJaUE2DwII=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=gUaoyHLZCDpnpo+GZt/AnJm7my9XmK4dB/Wegfxa4qgJ93vpQLMelZAgDvtM0AvJ/
	 JoxG5Fbo6gqcxu6fPe7LPhsYAmCUZTjcwAPHgDb2dhDF/p51FAJzqhBDkjM1d7TbgO
	 AU/Azk/p3ZDELSalrJCP6hH8aSyLbt3QtGJyTR43kFh+ovGyXxuT6s6/W1/fJEZmV5
	 q4QH3YdfMFCtpGzgdNUZNg5hzVFT2o7rDvKi805Q+gI9FJH+eldRYghuG1RnGnEbKo
	 Mp+hGgCyNCiFX7MCROA1hlZcWfAOrx87jGsoyR+iESHs+m4A+MejpUdbAQWz7G3jyO
	 TLDv2oPf+itow==
Message-ID: <9491bbdf-4022-409e-90b4-4bfa57f3f033@kernel.org>
Date: Tue, 29 Dec 2026 09:59:05 +0100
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
Subject: Re: [PATCH 1/5] dt-bindings: pinctrl: samsung: Add zuma and zumapro
 pinctrl compatibles
To: Luka Gejak <luka.gejak@linux.dev>, Trijal Saha <trijalsaha2012@gmail.com>
Cc: Sylwester Nawrocki <s.nawrocki@samsung.com>,
 Peter Griffin <peter.griffin@linaro.org>, Linus Walleij <linusw@kernel.org>,
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Alim Akhtar <alim.akhtar@samsung.com>,
 =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Tudor Ambarus <tudor.ambarus@linaro.org>, Marcus Ramberg <marcus@means.no>,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-samsung-soc@vger.kernel.org, linux-gpio@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261226165841.95848-1-trijalsaha2012@gmail.com>
 <20261226165841.95848-2-trijalsaha2012@gmail.com>
 <20261229-healthy-courageous-uakari-6a3bbc@quoll>
 <5B003C25-B525-4B15-ADDD-F5970A3671F3@linux.dev>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <5B003C25-B525-4B15-ADDD-F5970A3671F3@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 29/12/2026 09:56, Luka Gejak wrote:
> Hi Krzysztof,
> 
> On December 29, 2026 9:29:17 AM GMT+01:00, Krzysztof Kozlowski
> <krzk@kernel.org> wrote:
>> On Sat, Dec 26, 2026 at 11:58:37AM -0500, Trijal Saha wrote:
>>> Add the "google,zumapro-pinctrl" compatible to the dt-schema bindings
>>> documentation. Like on gs101, the registers are only accessible while
>> the
>>> bus clock runs, so the clock is required.
>>>
>>> The pin controllers of zuma (Google Tensor G3) have the same banks, so
>> add
>>> "google,zuma-pinctrl" with the one of zumapro as the fallback.
>>
>> Naming feels odd - I see no "zuma" on Wikipedia as model name, so
>> probably you wanted gsx01.
>>
> 
> We used the names from Google's device trees. In zuma.dtsi the root
> compatible for Tensor G3 is "google,zuma" and in zumapro.dtsi it's
> "google,zumapro" for Tensor G4. I couldn't find a gsx01 model number for
> either SoC there.
> 
> https://android.googlesource.com/kernel/devices/google/zuma/+/eb90f286/dts/
> https://android.googlesource.com/kernel/devices/google/zumapro/+/23fcad2b/dts/

Trivial search or Wiki gives you model, no? We don't take downstream
namings which are completely different than upstream. You must align
your work from downstream to upstream, so to GS101.

> 
>> Anyway, please provide in a reply the link to the SoC patchset because I
>> cannot find it in my mailbox.
>>
> 
> As far as I know we haven't posted the SoC patches yet. Trijal has the
> initial Tensor G4 and Pixel 9 support here, including the pin controller
> nodes in zumapro.dtsi.

No problem, this patchset will wait then. pinctrl is unusable alone and
there is no benefit in maintaining drivers which are unusable.

Best regards,
Krzysztof
