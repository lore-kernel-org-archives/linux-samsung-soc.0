Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797689643;
	b=vh7F35OCApCwQZ1xg6mMAjmeElJEZ3+vQhZgcyME6nGo6WjkgLtU2zf2FVYHEyBDay3Z
	 tkZIlXVKZuY8XdAR3BkEkTWcZ+6cfaK49IE2esM0tMgFXebLhZKHSnhy1WG1aLg5V84jy
	 hl7/bLT/aFtqO4YT7yS04zm9n+Lp8dy7eTFubJp6bOYsYGncjw2TPDyq1ZFVXFDb5dYLV
	 3cgDvlcdnIUlC9GYfuDrI+eZk+2ug4mX9OhXJj3QEf9KspXpNHP/KCcniu/oO3q6gZ0G0
	 1eGUUkeD/UwX93lcXWkRmmwMDj7MeUo+rkUYm/P89NemIkC1ERhVx86LEHI5MVY83uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797689643;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=yCsNL/+Ib2euDN8FxK99V82xrCkJ1rCMDMClssP3l3o=;
	b=szZgEMO2LpRdYOxrjpMhZHojinM/l8fr8NClPtTiaXUP6+kLiWFtobVHqaXRdT7B3/s/
	 hAue9qpExIe2xaO+Fn+gp+v8DCs3fglW5eb3PIYUeqsSgX9fYiPnR6xj6l/7EO6a0el13
	 cH2CdIw6/2/4ripxsAW1gACMDBrm50S7oSKlDCdlQ15XiRwV74XSPg0D45QIPO9abLFIY
	 ntjlL8qm6blkaogq0xDZwKJ2vtbUp/rZA86G+JO6A0P4m/zqzkhOYgcc7oYX9Yqcz/mDy
	 FdCPXnPhvJ4/8ZtmEB1q2Wm2tL2beSUS2D66tKNpz2ZXbFf1vdFlWTEfKcAUDBWLj/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JwYD6cd6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0400E606A32F;
	Sat, 19 Dec 2026 14:14:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JwYD6cd6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75CDE1F000D9;
	Sat, 19 Dec 2026 14:13:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797689642;
	bh=yCsNL/+Ib2euDN8FxK99V82xrCkJ1rCMDMClssP3l3o=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=JwYD6cd6Z+D4Td3IH0Nie5rxxjUGF2LW86geD5DNeVKmYGbjy2a4WCkvw6i7Z5bk2
	 S8kw2VBjlmkHX65kHljHpmQ56HeVEu9D3OgXzo14Q47S4EgwzBDy4DkrHdM0PBIjoK
	 LDhYUBD/fsMn21Gae2s40LV7nzQeyqzUtlHCUnzyKbtFq25jCmiL7K+i6zi4lRlRRI
	 e9rT2pfQSt9C4rjSZ3jyOnVqfUEIRfGQoCdKjHxFLKBR8FbZda/qL70Agrl72/H/g7
	 Cql8KAq7+SwCrOYsYct5+tMCNPuH4tLzkSehzLYfGdUJIPJI/s1WPeYf4FCLp6bSt5
	 aJmGge7SuU44w==
Message-ID: <b0179aed-5a92-4145-8baa-b16106223218@kernel.org>
Date: Sat, 19 Dec 2026 15:13:55 +0100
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
To: Tudor Ambarus <tudor.ambarus@linaro.org>,
 Brian Norris <briannorris@chromium.org>,
 =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Peter Griffin <peter.griffin@linaro.org>,
 Douglas Anderson <dianders@chromium.org>, Juan Yescas <jyescas@google.com>,
 kernel-team@android.com, google-soc@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261218-google-soc-list-v1-1-1f8ecc79dc45@linaro.org>
 <ayVn_tMn2vUQ8Z0C@google.com>
 <b05d854c-7238-44e8-9352-5fab3ce94599@linaro.org>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <b05d854c-7238-44e8-9352-5fab3ce94599@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 19/12/2026 08:17, Tudor Ambarus wrote:
> 
> 
> On 12/18/26 7:06 PM, Brian Norris wrote:
>> On Fri, Dec 18, 2026 at 03:46:45PM +0000, André Draszik wrote:
>>> A dedicated mailing list for Google Tensor SoC development is now
>>> available at google-soc@lists.linux.dev, archived at
>>> https://lore.kernel.org/google-soc.
>>>
>>> Add google-soc@lists.linux.dev to the GOOGLE TENSOR SoC SUPPORT entry
>>> alongside the existing lists.
>>>
>>> Signed-off-by: André Draszik <andre.draszik@linaro.org>
>>> ---
>>>  MAINTAINERS | 1 +
>>>  1 file changed, 1 insertion(+)
>>>
>>> diff --git a/MAINTAINERS b/MAINTAINERS
>>> index 08f70fe7acaa..409e4e1b0fe7 100644
>>> --- a/MAINTAINERS
>>> +++ b/MAINTAINERS
>>> @@ -11595,6 +11595,7 @@ GOOGLE TENSOR SoC SUPPORT
>>>  M:	Peter Griffin <peter.griffin@linaro.org>
>>>  R:	André Draszik <andre.draszik@linaro.org>
>>>  R:	Tudor Ambarus <tudor.ambarus@linaro.org>
>>> +L:	google-soc@lists.linux.dev
>>>  L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
>>>  L:	linux-samsung-soc@vger.kernel.org
>>
>> Since we'll have two soc lists (Samsung and Google), does that mean it
>> doesn't really matter if Google SoC stuff all goes to both, even though
>> there's a pretty distinct line between "Tensor built on Samsung designs"
>> and "Tensor built on Google designs" SoCs (and therefore drivers, DTs,
>> etc)?
>>
>> As a developer of "Google SoC" stuff, I don't care -- I probably want to
>> see both. But I wonder if a developer/maintainer of "Samsung SoC" stuff
>> would think differently about the non-Samsung-Tensor work.
>>
>> Or maybe I'm thinking too hard. Information overload is the default, and
>> everyone always has to apply their own filtering (manual or automated)
>> regardless.
>>
>> If we did care though, I suppose we'd want to split the MAINTAINERS
>> entries.
> +1 for the split, otherwise one ml entry is enough. The idea for a
> dedicated google-soc list was to not pollute the linux-samsung-soc
> list. Keeping both under the same MAINTAINERS entry defies that.

I think the problem is merging GS101 and LGA SoCs together in one entry
as well. Or rather having two mailing lists is the result of that merging.

Years ago I was using Patchwork to manage Samsung SoC queue, I stopped
it probably somewhere around 2020 but now I am back to it, epsecially
after b4 review interface. Since GS101 patches are sharing Samsung code,
thus are supposed to be taken via Samsung SoC, then I need them to be in
the patchwork.

If you remove samsung-soc mailing list from GS101 entry, I won't get its
patches into the queue, except being CC-ed.

Best regards,
Krzysztof
