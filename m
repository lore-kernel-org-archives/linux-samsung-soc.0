Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850327;
	b=0TrLYE7iB6kvmSNUN/x6P0E5HvGT1nDsqBLMHmckVfDqC7/XWVlhR5uuNbLi4PQcokN3
	 Ujm546qUny0KG4rtAwlwpfHI8DwSuiVobeIT7ywBmPRzvqQbWnHcmcP7A3ULP5hqNYXW2
	 yqJciNqVvan4JzGOxpgGp9r5AWcsgnoJzChFh//96mkBB1kHXbl0bFbkz/imbqbo4TuNd
	 u6esg5YE/0wUjoASKPnU6+B707eF2uUmIiZYcaa2HIphy1UxEZgYSlD2AZXs55DoYBd0M
	 m/ZQ+je65HDFa1nQOo+H9j73ACc8YIkOy6xFnxoUPlxr1p418wDE7/HwXo3QMy5LOOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850327;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=LkX5VwFne6XsJylUUxICPlgiogJzS5ztS+1zAREDXbg=;
	b=E9etP7HfnlTWWhpSWUFJ7Or3pUBXZWjD0M/BBw7TAfkgdSLmkjtSeFWk9QEzVxM89IhA
	 7U6Wk36Ven7gQUNFaVIeJLI8JlA65A/0qcLn9MQZ+1BNtZspWzNVvjyli9xe4KzqID+w6
	 pk1fATdJXyVwBXQ2+xiv6zUfAK+1xcxo9lwvSYpkCF4Zqw7KWVvLdh0cdoWopuFvxTWzY
	 2RMNkUrDy7GUL//psefURx3v80T9lyKYGCNUfJCLsw0/Ew2h9Lin02TveywzeytIrnlek
	 x0oWtARzXFg33OcqZR+BeWs0I7VY1fuhMuJaBUR6Y0bXEr2l+hkAKOrLrGwQa5SRScg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZyTM1QN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66F2F606A31A;
	Mon, 21 Dec 2026 10:52:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZyTM1QN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0041F1F000D9;
	Mon, 21 Dec 2026 10:52:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797850327;
	bh=LkX5VwFne6XsJylUUxICPlgiogJzS5ztS+1zAREDXbg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=cZyTM1QNd32bsInGrnhvz4r54rjFvjObGb623g2P5hx6XJ7xaWM8dWur5QXVmd4U4
	 Bfbkk6YKqPi+k+4H/NlUbJ+I/pN5YKacEaGaKiI+or0y2B8200RAfY5dLdQXIwykwu
	 2QnR1tugHA3Q0Uuw4PtHN5X8kgKekdGNfHwMSMtQ9VFtSBV5bbqYic6nVgUjAL3PLy
	 ZbjleTsIrf7ociggDGd2ukS4or4QuufZFRooWdjviURF8VbyiWa6h1ufIwB2LYaH7L
	 sJ6S1YjGnDDx/xGqiS4Kl+p6mgg0plm85enMw2OB+HMXgeigt935UacQCddvffgXiI
	 qWlq7mkElx0Xg==
Message-ID: <6cde4ed0-f0d8-434c-a313-9608ca2a47ba@kernel.org>
Date: Mon, 21 Dec 2026 11:52:00 +0100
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
Subject: Re: [PATCH 3/4] dt-bindings: clock: samsung: Remove define with
 number of clocks
To: Alim Akhtar <alim.akhtar@samsung.com>,
 'Krzysztof Kozlowski' <krzysztof.kozlowski@oss.qualcomm.com>,
 'Sylwester Nawrocki' <s.nawrocki@samsung.com>,
 'Chanwoo Choi' <cw00.choi@samsung.com>,
 'Peter Griffin' <peter.griffin@linaro.org>, 'Stephen Boyd'
 <sboyd@kernel.org>, 'Brian Masney' <bmasney+clk@redhat.com>,
 'Jerome Brunet' <jbrunet+clk@baylibre.com>, 'Rob Herring' <robh@kernel.org>,
 'Conor Dooley' <conor+dt@kernel.org>, 'Sam Protsenko' <joe.skb7@gmail.com>
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
References: <20261221-clk-samsung-nr-clks-v1-0-daab0fa130a0@oss.qualcomm.com>
 <CGME20261221083600epcas5p34fb4c9161176411a6ea55c881882794c@epcas5p3.samsung.com>
 <20261221-clk-samsung-nr-clks-v1-3-daab0fa130a0@oss.qualcomm.com>
 <102065302.41797850202818.JavaMail.EPCPADP1NEW$@epcpadp1new>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <102065302.41797850202818.JavaMail.EPCPADP1NEW$@epcpadp1new>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 21/12/2026 10:15, Alim Akhtar wrote:
> 
> 
>> -----Original Message-----
>> From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
>> Sent: Monday, December 21, 2026 2:06 PM
>> To: Krzysztof Kozlowski <krzk@kernel.org>; Sylwester Nawrocki
>> <s.nawrocki@samsung.com>; Chanwoo Choi <cw00.choi@samsung.com>;
>> Peter Griffin <peter.griffin@linaro.org>; Alim Akhtar
>> <alim.akhtar@samsung.com>; Stephen Boyd <sboyd@kernel.org>; Brian
>> Masney <bmasney+clk@redhat.com>; Jerome Brunet
>> <jbrunet+clk@baylibre.com>; Rob Herring <robh@kernel.org>; Conor
>> Dooley <conor+dt@kernel.org>; Sam Protsenko <joe.skb7@gmail.com>
>> Cc: linux-samsung-soc@vger.kernel.org; linux-clk@vger.kernel.org; linux-
>> arm-kernel@lists.infradead.org; devicetree@vger.kernel.org; Krzysztof
>> Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
>> Subject: [PATCH 3/4] dt-bindings: clock: samsung: Remove define with
>> number of clocks
>>
>> Number of clocks supported by Linux drivers might vary - sometimes we add
>> new clocks, not exposed previously.  Therefore these numbers of clocks
>> should not be in the bindings, as that prevents changing them.
>> Remove it entirely from the bindings, once Linux drivers stopped using them.
>>
>> Signed-off-by: Krzysztof Kozlowski
>> <krzysztof.kozlowski@oss.qualcomm.com>
>> ---
>>  include/dt-bindings/clock/exynos7-clk.h            | 12 +-----------
>>  include/dt-bindings/clock/samsung,exynos7870-cmu.h |  7 -------
> 
> Probably two patches, I know exynos7 is common, but still two different SoCs.
> Two patches will also ensure that during bisect only one SoC change is effective. 

sure

Best regards,
Krzysztof
