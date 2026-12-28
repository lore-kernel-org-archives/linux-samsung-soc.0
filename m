Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798443645;
	b=GeqxKQ0h7Mv0YD7BhtljW/5E5XWsjQNwVXPyvNg4CHns8aWK3ujF4Yx4G8kACMJCMgUv
	 JvANIGIW+20UJQAJuk8/uarrgZIPEAH9AVNnlMJ2494Bz0Idik/gklDEZv2E3QsUMs520
	 pJQyoG0ZWH0d+easgyoml2yLHR1/rhVLEuzODJxbohVh8DED/msnKypHXYDmjOIXnCn68
	 EBdNh48+Vsz/TKWdOjZidJri6jdRzdkD6fuiNb3cC95cMvRYYKJYkS8dam5Q4E6pfP39w
	 x9vkixbZnUsTFhp64JFub0tDWKBm3CZU0TMI2mGhKEEOTspOoFuZq4eo1HIQzamFcbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443645;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=+c/vg/Thhm997hZDcrE5AXMTqYDTCt6KwoGZXehe54Y=;
	b=XORWFjQqu3bm/I1RMtbf674L4bcku7r8olTD/8ijdQFpLDjUA7DUVqJw6SMHhU7fTbh8
	 mBcatk+418fwuSDua/fwnoTBNu66Yugrki9ISvFfJDbScOwpTYO52dGzclWqAz/E2mVnW
	 6oRL6Xtl4F3hJcAMW8sP0qQaOXF3T09lrQj9rQVEgDIll6ymxxtTGBpRe36vnOioOh1so
	 Hb2UJGkQlHIvrJXnkE1UTFLq1/x9F9/9PTiA2YW9fNk8sw2gXtY8ahGnQHrqxQaqeykFx
	 tlxKDF+kZ4sYUtYKCy4pXlu0mWcUZGf+Gw2Q0BoRtPEKCTJze5BJYkzkQdgFf2ziKIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=El5EMsnX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 736BB606A31F;
	Mon, 28 Dec 2026 07:40:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=El5EMsnX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A7911F000DA;
	Mon, 28 Dec 2026 07:40:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798443645;
	bh=+c/vg/Thhm997hZDcrE5AXMTqYDTCt6KwoGZXehe54Y=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=El5EMsnX+MGpc9lQZogh/+Jzbp1d9Vj9Wvm8Lv1pG77ONDOzFaq1yO/QQzYtFt+sy
	 yexUuExf6LMUuGU9PnZM49lz9kWqYrxFL4Mj+gH+gHJ2Tr5vLjJYMPa09zwAEIQXAR
	 M0hFkMuaS04/jIYQqd3x2dQToF3woXampsClzqRkIswsUeWYbPK/8H1O5tsIu4FIM6
	 j35V7tG0hm0X7Y6kJT3R+EMJCsNm1E1Cj1QNZI5VoKfKSW1hGDpVekVcbN1NexVuX4
	 JL6zYfq1WdL9ecJoDlLs0l0XkfLXfh07Zm2i342uKzvL4QUnobOLefwhDaVYuDfmrC
	 HfUop6PRAe0fg==
Message-ID: <31d99bd2-4d22-4de4-b799-d218025a77c2@kernel.org>
Date: Mon, 28 Dec 2026 08:40:35 +0100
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
Subject: Re: [PATCH v2 1/2] dt-bindings: mfd: samsung,exynos5433-lpass:
 Describe Exynos7420
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: peter.griffin@linaro.org, s.nawrocki@samsung.com, conor+dt@kernel.org,
 robh@kernel.org, lee@kernel.org, krzk+dt@kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 alim.akhtar@samsung.com, linux-samsung-soc@vger.kernel.org,
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev
References: <20261226-mfd-exynos-lpass-exynos7420-v2-0-88eb74fe39b1@gmail.com>
 <20261226-mfd-exynos-lpass-exynos7420-v2-1-88eb74fe39b1@gmail.com>
 <20261228-deft-neon-cuscus-84ef8c@quoll>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <20261228-deft-neon-cuscus-84ef8c@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 28/12/2026 08:36, Krzysztof Kozlowski wrote:
> On Sat, Dec 26, 2026 at 11:49:52AM +0000, Jiang Tianyou wrote:
>> Add samsung,exynos7420-lpass alongside samsung,exynos5433-lpass.
>> Exynos7420 (hardware VERSION register 0x00370100 observed on silicon;
>> Samsung's universal7420 driver maps the compatible to LPASS_VER_370210
>> without reading a version register) retains both the LPASS TOP
>> (0x11400000) and LPASS-s (0x11500000) register ranges, matching
>> exynos7420.dtsi and sound/soc/samsung/lpass.c.
>>
>> Keep the existing Exynos5433 sfr0_ctrl clock and example untouched.
> 
> I do not see how you kept sfr0_ctrl untouched. Or what is this even
> about. Your new device does not have sfr0_ctrl, so are you speaking
> about existing device? But how could you even touch existing binding?
> 
> Sorry, this does not go to the right direction and LLM gives you all the
> time wrong hints.
> 
>> Unlike Exynos5433's CLK_PCLK_SFR0_CTRL, Exynos7420 CMU_AUD does not
>> register a pclk_sfr0 gate (drivers/clk/samsung/clk-exynos7420.c:80,
>> 3320-3332 declares the enum entry without a gate). For Exynos7420,
> 
> Drivers are irrelevant. You describe here hardware.
> 
>> describe the sramc clock and the reset-only dmac clock (briefly
>> enabled around the DMA software reset pulse so ADMA can clock-gate
>> independently afterward) and provide a full example with power-domains
>> and child nodes. The example uses literal clock IDs corresponding to
>> ACLK_ADMA (5), ACLK_SRAMC (8), PCLK_I2S (3), SCLK_I2S (1),
>> PCLK_UART (6) and SCLK_UART (7) from the Exynos7 clock series so it
>> validates standalone.
> 
> I understand nothing from entire commit msg.

And to be clear: whatever you claim here that Exynos7420 does not have
SFR0 is not true. It has. Its address space is almost the same as
Exynos5433, so SFR exists and it has the same or almost the same
register layout as Exynos5433. Exynos7420 comes additionally with two
watchdogs, sysreg and VIC.

Best regards,
Krzysztof
