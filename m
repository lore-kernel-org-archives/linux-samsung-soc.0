Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844372;
	b=s/ipxcFcBRE3a1lNAR+Gc98AhLcL4aReHmbrxNmn6DafX/lRlypix3C/ZfiR556JqYAi
	 19R4fZoMJFQVq85rI0NlD/RoOA91QsfScdl2hjLYCOcV3kZcvYY1sgOHkOprn1SqMqXaK
	 XhwcZe+3d3E0qdtf547OEfhKr9KXjWzXPg108MfhwD1KhFLHgcSzfiSPWGiCmXo5V2pmi
	 rDHPXAaD2QAUpq8FX/PR9JCsZe/cpVh6cSkE7DsvHjWZStSsrWOkbfBuhiIdh5G5eB6FH
	 gnWWmrsRiMkANVkCYMpAKFOAnvC4HNfamYMa5GKGhZbI905BvDswbFKirEDS0OfBXQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844372;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=+2+t6CzsE4+P4xoA0pzm51WJ7PVQWkoRFdzOwEDt+jQ=;
	b=iMR4laMMANCKHYuhG0WhBfZlNC2+5ZDdCcRJq1WhfAkaq9tiU/Cb8zpybH6Em3SBctpu
	 vGQyFMGM/2gN5NCKESKYWcPLTwXwbVEovYxCiUm/2BQBtjHsXQONFaYlvQTrpe8jf+8Ne
	 6bvOnUOhplp7Bb+9Wqc9TI4MugCxFECMmnl3Zra8L8IVvXtxVoCL6y+ZKamynYVaHiq1Y
	 IC0uVK1T/LbUcHP/LN1ZmgGOzBecwfdOS+Z73Sa+4Cn+mbCKvpBXq1B+QShaQHWF7UN8w
	 CFtrzK4On/ZfW3mYoIDb5B5/5EcA1RM9zdCMTw5qFzz/+eGPVGsbPRojqerAXz390lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZCsBZQjn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2434E606A31A;
	Mon, 21 Dec 2026 09:12:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZCsBZQjn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C23631F000DC;
	Mon, 21 Dec 2026 09:12:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797844371;
	bh=+2+t6CzsE4+P4xoA0pzm51WJ7PVQWkoRFdzOwEDt+jQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ZCsBZQjnFFM7rbxFKV3bVhvjeboGi4dkUBdxOpuHutu5pLAtXCLodXJb/DcdyuHd3
	 y8x+I2nrlf90rnZpqyAHi1+TvPVwHcPha2IR7VtkoiGBPKa6ReCb1ANO/+ivK/0aal
	 xvO8IHuz+qJ2JHzA/ht+lsvG6FJvCWR1NnkOKwESIvyixz1XYJb9U3ZOuohUPmg3+w
	 8wazNwNLxjkHW+9Z1ixeR4x8J9fWaUuROYskkc1eIstdALcBqUd1hjQ+JhLECGzpcl
	 eQUpCvZNVsxY9bVA5AxVZnxXbX60d/cHCw/nxiAEpwt5vxNTCg4llltw/tmFRTJBrZ
	 g2OEo/sWPBQfA==
Message-ID: <6c816362-6c4a-4acb-824f-34e560632dce@kernel.org>
Date: Mon, 21 Dec 2026 10:12:45 +0100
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
Subject: Re: [PATCH v5 00/14] Add clock support for Exynos8855 SoC
To: Alim Akhtar <alim.akhtar@samsung.com>,
 'Raghav Sharma' <raghav.s@samsung.com>, s.nawrocki@samsung.com,
 cw00.choi@samsung.com, peter.griffin@linaro.org, sboyd@kernel.org,
 bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org,
 conor+dt@kernel.org
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, is.gandhi@samsung.com, ts.amit@samsung.com,
 pokala.reddy@samsung.com
References: <CGME20261210063244epcas5p1a09d48a4b8e62999cf0ada41d80489fc@epcas5p1.samsung.com>
 <20261210065023.3056582-1-raghav.s@samsung.com>
 <000501dd9124$d8e688a0$8ab399e0$@samsung.com>
 <5f9ecc81-a8e3-4665-b342-3b7e41a163cc@kernel.org>
 <001301dd9129$846d38a0$8d47a9e0$@samsung.com>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 xsFNBFVDQq4BEAC6KeLOfFsAvFMBsrCrJ2bCalhPv5+KQF2PS2+iwZI8BpRZoV+Bd5kWvN79
 cFgcqTTuNHjAvxtUG8pQgGTHAObYs6xeYJtjUH0ZX6ndJ33FJYf5V3yXqqjcZ30FgHzJCFUu
 JMp7PSyMPzpUXfU12yfcRYVEMQrmplNZssmYhiTeVicuOOypWugZKVLGNm0IweVCaZ/DJDIH
 gNbpvVwjcKYrx85m9cBVEBUGaQP6AT7qlVCkrf50v8bofSIyVa2xmubbAwwFA1oxoOusjPIE
 J3iadrwpFvsZjF5uHAKS+7wHLoW9hVzOnLbX6ajk5Hf8Pb1m+VH/E8bPBNNYKkfTtypTDUCj
 NYcd27tjnXfG+SDs/EXNUAIRefCyvaRG7oRYF3Ec+2RgQDRnmmjCjoQNbFrJvJkFHlPeHaeS
 BosGY+XWKydnmsfY7SSnjAzLUGAFhLd/XDVpb1Een2XucPpKvt9ORF+48gy12FA5GduRLhQU
 vK4tU7ojoem/G23PcowM1CwPurC8sAVsQb9KmwTGh7rVz3ks3w/zfGBy3+WmLg++C2Wct6nM
 Pd8/6CBVjEWqD06/RjI2AnjIq5fSEH/BIfXXfC68nMp9BZoy3So4ZsbOlBmtAPvMYX6U8VwD
 TNeBxJu5Ex0Izf1NV9CzC3nNaFUYOY8KfN01X5SExAoVTr09ewARAQABzSVLcnp5c3p0b2Yg
 S296bG93c2tpIDxrcnprQGtlcm5lbC5vcmc+wsGPBBMBCgA5AhsDBgsJCAcDAgYVCAIJCgsE
 FgIDAQIeAQIXgBYhBJvQfg4MUfjVlne3VBuTQ307QWKbBQJp2mE8AAoJEBuTQ307QWKbeaIP
 /ihHTkTW4KsN/DQ945JJbyu5tI0J80Wue7QyyLPglyKfhgb5cLLNPpOC8cCIJsc7+W3i2P38
 s2c1cOH6CYGE7E9ur3Vfme8NW2S2I/Z8VC7bZnzyS23wT17LrsdS/qCpx4o8U+pt/xdXDKph
 EGRYrIEmMpUWvyYzyYKGIe25FtaayIIKpq8eZYyFcp2f/sG5IkOW5uZzHPMPdcm87jU7fyuQ
 rAU2vx9r+ulUfQ/q9Z2roC/ode3l7t2pN7BCBCsUDp6JCrUyZrtT1e7EbA0ZRP3aOBNk2P2E
 DQOgJGjGdO5Yx2Y9LFtltu6JbsBJHi1syGRX3AtQYOMc4Y1WGoeZJmMlvKj2ZqqXNkcWi2DS
 IQEWB0uW6CqFsBBIMGDa+6OzdaVO/uAVXWDWml02Men3CILdI1MbVjoh8ECqYUY7OQ+JJvNN
 vnliuq5WM3Ghd3jg/LZZrxXjdIginRHFQCjIJYLKpLZWm1/iDFedcfzqRNYmTtqscdCNHW41
 oT3Z7BmO9xwdjuwBS6nmS6JJwkbf5Ot2QR4pB/DRU7ZwjT1qHe+9r9gF32wXVQatHNGK/VVu
 sfwOnkdxCWkp/qb2gdQRmZh+SedStWshigH6sNfuHBloF/q+hjMRc8b2m326OZdrbSHwY1Sz
 vti8Hn7n8NjdHO9LKB7BIdjkA9DA5WsqOuVCzsFNBFVDXDQBEADNkrQYSREUL4D3Gws46JEo
 Z9HEQOKtkrwjrzlw/tCmqVzERRPvz2Xg8n7+HRCrgqnodIYoUh5WsU84N03KlLueMNsWLJBv
 BaubYN4JuJIdRr4dS4oyF1/fQAQPHh8Thpiz0SAZFx6iWKB7Qrz3OrGCjTPcW6eiOMheesVS
 5hxietSmlin+SilmIAPZHx7n242u6kdHOh+/SyLImKn/dh9RzatVpUKbv34eP1wAGldWsRxb
 f3WP9pFNObSzI/Bo3kA89Xx2rO2roC+Gq4LeHvo7ptzcLcrqaHUAcZ3CgFG88CnA6z6lBZn0
 WyewEcPOPdcUB2Q7D/NiUY+HDiV99rAYPJztjeTrBSTnHeSBPb+qn5ZZGQwIdUW9YegxWKvX
 XHTwB5eMzo/RB6vffwqcnHDoe0q7VgzRRZJwpi6aMIXLfeWZ5Wrwaw2zldFuO4Dt91pFzBSO
 IpeMtfgb/Pfe/a1WJ/GgaIRIBE+NUqckM+3zJHGmVPqJP/h2Iwv6nw8U+7Yyl6gUBLHFTg2h
 YnLFJI4Xjg+AX1hHFVKmvl3VBHIsBv0oDcsQWXqY+NaFahT0lRPjYtrTa1v3tem/JoFzZ4B0
 p27K+qQCF2R96hVvuEyjzBmdq2esyE6zIqftdo4MOJho8uctOiWbwNNq2U9pPWmu4vXVFBYI
 GmpyNPYzRm0QPwARAQABwsF2BBgBCgAgAhsMFiEEm9B+DgxR+NWWd7dUG5NDfTtBYpsFAmna
 YUkACgkQG5NDfTtBYptX+BAApg32CkxwNucNEi8WfWA8oKkW0y8YDuY6ORMo9FWNGiT/OTy0
 vyJrLocrpn86zwfjVp+eCrssPYh8eqJfnWqmYv6ACQtHPYzPZQ3mSo8H97Z01oUxITzCxpXm
 ZkLgPIqtDPcC2E3dPM/fVxcyowM8XsaMA9wcsaUYrta8toOq2b9tKcjleKMfMrm0gQ9u7wUc
 QbLkwj6TCLOwucb07GXzLTNF9PZmaDUpKAZjMjmrW+le+SFvQbhamx0rxLWPR0NWntXpbCn+
 +ACch03p/JyTBVktxFsFyCt7pTPE1kEaeuXBTe/a2D9iQvRxRW19LvuO2e59/u1wYUiH/orz
 wbIC2S4dBsPAPihL3ztOU1yE86GPyQtSE0kU+/7snnLt4QGi6PChf3t5gnNjAzjUUovO8rgI
 c+5yN5heq5loYHgK6OQ9OlHzsPHO9e9MOQcKlFycs1pyijFGzDwdNUm/SchK8iWT2QApTx4A
 K9bCVaboTA2T77QYkRcRJYSsO1alGX0ome/hMLD1daXlkrNUp1HWa3K4iytLRXjCSIorWiGs
 n+q3krnpXu3TFkA8qtOFZMdnIiFuiq1yLT8hptsV5xh1TA2nsVvSYiaCr3q4s4BKjS/KrLDb
 qoxzw8ISjdUp4pA85vb6YLCmb39NgidD+7PmAr65lBNveIFynTgsja1rRQ4=
In-Reply-To: <001301dd9129$846d38a0$8d47a9e0$@samsung.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 21/12/2026 09:58, Alim Akhtar wrote:
> 
> 
>> -----Original Message-----
>> From: Krzysztof Kozlowski <krzk@kernel.org>
>> Sent: Monday, December 21, 2026 2:12 PM
>> To: Alim Akhtar <alim.akhtar@samsung.com>; 'Raghav Sharma'
>> <raghav.s@samsung.com>; s.nawrocki@samsung.com;
>> cw00.choi@samsung.com; peter.griffin@linaro.org; sboyd@kernel.org;
>> bmasney+clk@redhat.com; jbrunet+clk@baylibre.com; robh@kernel.org;
>> conor+dt@kernel.org
>> Cc: linux-samsung-soc@vger.kernel.org; linux-clk@vger.kernel.org;
>> devicetree@vger.kernel.org; linux-arm-kernel@lists.infradead.org; linux-
>> kernel@vger.kernel.org; is.gandhi@samsung.com; ts.amit@samsung.com;
>> pokala.reddy@samsung.com
>> Subject: Re: [PATCH v5 00/14] Add clock support for Exynos8855 SoC
>>
>> On 21/12/2026 09:25, Alim Akhtar wrote:
>>>> link to v4: https://lore.kernel.org/all/20261203151046.1562399-1-
>>>> raghav.s@samsung.com/
>>>> Link to v3: https://lore.kernel.org/all/20261113110612.3265841-1-
>>>> raghav.s@samsung.com/
>>>> Link to v2: https://lore.kernel.org/all/20261009120137.2801911-1-
>>>> raghav.s@samsung.com/
>>>> Link to v1: https://lore.kernel.org/all/20260728121111.2077860-1-
>>>> raghav.s@samsung.com/
>>>>
>>> Can you please take a look at v5?
>>>
>>> Do let us know if you have further review comments on this series.
>> I do little review just before and during the merge window, so probably not
>> soon, but more important this has unanswered Sashiko comments of which
>> at least few look reasonable. As I explained on DT IRC a few days ago - don't
>> be surprised if patches are unreviewed if Sashiko feedback is unaddressed.
>>
> Thanks for a quick reply. The v5 change list does mentioned that few of the Sashiko comments where fixed,
> those were the important ones. 
> I am not sure if expectation is to reply to all the Sashiko comments? 

No, but as explained on IRC, I cannot review everything and I prioritize
the inbox. Unanswered issues is one of easier filters.

Best regards,
Krzysztof
