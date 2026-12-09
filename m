Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796801675;
	b=kneR4b/OKCL/lTbUolumqOy3jKKT6Bddtf96peoBuWlpFdTV/sSp7nkEP5AszQyMo4vi
	 HEac2XoxcgOb2lfoAATS4nOcBziGAdQgZgXCxgHjolqfy1iJMF7+r3+jnFUygw9c6cVzc
	 DqzKf7s4R9wHlNpkqhm5KZ8qbt6e9IoK+GoqG1pO3qEEKE4O+r3BaZDiHujdrIvPIMg8L
	 Q+Hz2fSMrZ4EUnxA+bN9VpK1FhtEB5/5yUg0h2El1IID9O91EZmWgWvPb8qIjN1GV845C
	 GsU9WkiLfZEkg6rrExW6UUXcaQSmZVW+ZUwmBKf9yUpN0RQou1i8ndYocP4BC1lHU1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801675;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=tHOf3MYMMsJGjzIO9LEya5VAZHOZbWqlRnJ9FszXpAo=;
	b=SrCkdK0qcbvHRYIOBlaa4Phsqp4xHMo43dYtVp4gZ+FC8AomWdg1N3503Yr9i6u+09RO
	 pW2THdaarA67zkDRMbdd6xgfFVZQs0+8XHk8LC7KTYTS2cihDM6+kPlyndjfXAinIuuvA
	 LKDd4YUyObZZq5ee7tOs0U9opbz8E2dX2Hqibv7yJCsXvYaNpfHgFVYqRqkA978zOkZ7j
	 RNAOTUnh1nq4dvjKzmQEp0K0uUwJa3o2vDdoBytctpFZ+hkYdzRfvUc+fRmIGTJbtGSnE
	 9Qugzeo8roqYdbqD3uzsTlHcBhK9BS85sa9rah+/uFP6C+sSO70lNGBihzNuq5njFdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=LAK1jiem;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.33
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010033.outbound.protection.outlook.com [52.101.84.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74660606A6B6;
	Wed,  9 Dec 2026 07:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74660606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=LAK1jiem
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EGURzFLANbzV0JcrEIai0KrjuHEf4DGIEil3MVWnR1fB5oZLrL42dOvc//eOrWq19a8LcH8RuuYgfOjtsJ3HMDwyv6jPmVMAkA583jqpKfQ/CbyY9/wWV0XrrIqk0dUexDB6jCb0i5GlBbQR0znhE9lYOkW8Y2O6iQtPNT1ZN2FshYZIMmT7tZCuGUFQ7XXc7Q1T7ps9FPaOQB5PNxy5qu/+XSpO06VEc4va7TZfkXI0t1MPUdhIXiwzXLGFTGkBzD11Pem5c4XoMWWj0wID6ClTwDah9zM9gJgFuX5Aps5qCilKrAfnP5/X2cWPImIyYyBvw9mbfL8pO6EqSStswQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tHOf3MYMMsJGjzIO9LEya5VAZHOZbWqlRnJ9FszXpAo=;
 b=P4k/XdH6fXDxmQAgttp7+0qCDy2N/UGjw++obrW9RW0DAkBK0SPDkZH/OaropKYXAN8FdKyCq+A1DH8dZOKefRL+BRhAWVxQ3SzqwpWOZnJ1/Lpzi/ROqDh/p3gr+4Mq83OY6IgJ9T+qAr58hqnF+fB2bJnryL7m05nVVjtIv5EqrNf/NI6xLQuLUaIztZtWBkrjupKzSVCtqukWcmloMcFld+frDQb7JjOfB9nvzyKRJQJVF/JDvkHGSb1hn6aGYRWXPri77QCKJFKnsDcqUCAE8tLg/uM9fZT5ZWcgbLBqv0unLheexGiUdZNstySv17hI1+I60zF3Xd8WlsrvoQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tHOf3MYMMsJGjzIO9LEya5VAZHOZbWqlRnJ9FszXpAo=;
 b=LAK1jiemfE/tKRGtaO1/qeuTlyxbcI0fbpqebyqFUiq/4XD5ky/gEGWFARTdekvbPEZxTc0zsJVJL8TO8hGUU8t3sI6b0fqPykCqpdvno6oKafVD/yS28pzVm2rLbciQAuymsL+t346OZrA6uJIj+7jF/40n/tWdm+fV46PzCgc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by OSMPR02MB11193.eurprd02.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 07:34:29 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 07:34:29 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Wed, 09 Dec 2026 08:33:11 +0100
Subject: [PATCH v2 08/22] ARM: dts: samsung: exynos3250-rinato: add
 newlines where applicable
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-exynos-arm-cleanup2-v2-8-7c2183eddaed@grimler.se>
References: <20261209-exynos-arm-cleanup2-v2-0-7c2183eddaed@grimler.se>
In-Reply-To: <20261209-exynos-arm-cleanup2-v2-0-7c2183eddaed@grimler.se>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: kernel@axis.com, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Henrik Grimler <henrik.grimler@axis.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4187; i=henrik@grimler.se;
 h=from:subject:message-id; bh=1qxkRFsDdH8JXFKMIhAaAk8R7+9rV3sfn/6NEYOcGC4=;
 b=owGbwMvMwMW4gT3Pk7swMZvxtFoSQ7YkS4wZb4e1Vd//64p3jv7/uGnGsyvHfGNLq6+znWzct
 8Z63pajnYzGLAyMXAyyYoosOvWa66Z3yqdIrnx0FmYQKxPIFAYuTgGYyN/LHAzLSz+9e5F+y4Bv
 0ye/0MqDXPsP+3q/+O86vVf5pXi5dk3C9xvW/EcZpC5vSznQebnOPnl5HzOD4yWLV0tPfvgi23c
 /ObCwW7M+oMD3T/DFac7CqpYe5vUMJ+fflStzi7hSlrrsdJmZjvPqQAVPxhuSHx32aof+XRVnnL
 o4+tjyW2mr2ZYtksjZZCNrdG+ylsziZ4a7InRmSmUmfY+6pWk8/3l7TmiTn5v1+nxFS997fa050
 vvjnSNrpfobQheqHGl4yKCs/ezY0jr9A/ZSgs9W87nYWW47xp7wKOmzpn2QhM4sIdFPT65VLNF8
 Oe/yDwnd4yK//wc6XghQDHX8GbM7nk+VL5lF+mXIPuM0AA==
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: MM0P280CA0039.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:190:b::31) To PR3PR02MB6107.eurprd02.prod.outlook.com
 (2603:10a6:102:69::13)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|OSMPR02MB11193:EE_
X-MS-PublicTrafficType: Email
client-request-id: a55a0540-578e-457c-a1c8-0a5555aa523a
request-id: d4bf432e-e965-441b-17b3-08df55c6dbc4
X-MS-Office365-Filtering-Correlation-Id: d4bf432e-e965-441b-17b3-08df55c6dbc4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|376014|7416014|366016|261026121527099003|261021121427099003|261021123027099003|261102123227099003|11063799006|56012099006|10067099003|22082099003|261009223027099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	l6nKRisV7KtjXquOpFjXZkMpe046rKNOIoYRHQy8CNJwyoLMQQSUAZvy8Gx4kj6nt2fsGUXCHG/eu1wrfZJZyroS/4OkdsHcXF40isvRguZ+EqenLu5YHoId5FhJxoU1cd+qwcEOTh+kYfDwKKaZbP9kBnagy2oVbUZpC5JBv2St20CaEdc8iygvpfhfECLXEwE8E/WM6lXdmqAaWkdAAMJEVnMyuzg4zXBH3lD6xnMlc/0698C54BkgFWRIoRX17A9qwzquVep1aGcyeFW1PRWSVY/jLtTkL0rq8ZZOYxrb9+CHtRaNkvFIMmySHOHqpUnFKIRZ5X7HvKJRrPg74/z2WNLqEiXCpI/E+SIj52IOmyAmswslMpJrXsnQp16wCvo80vJeeIFw7H9sD1ZEmJpIaimfoMtDjwa1zqtxhRCqiqOpb7gOGAnci7+FSKQEz92G1PYeZEFZYcNd90yuf5B859PDobAcD1FXYB75OdcoXgKjZ1Pexq40/U0TQxewUTx/RyeFtuvV8GDIROg4k0khABhqwwkhHjZPKLzWOaPWYswXDOuYS4Lg+cKANAZWmPCZV4AluarZe6rBl7JhvLHiJsM4qXNgDzbKqMLmL/+OtMYs8cZRQh7qFBCM8sQlaAlTFn/FuFuDq7PjXtwzw5E54m71cSQ4WkxDDh1Ey8g=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(7416014)(366016)(261026121527099003)(261021121427099003)(261021123027099003)(261102123227099003)(11063799006)(56012099006)(10067099003)(22082099003)(261009223027099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UFZpNmg4WDVyYm9MbWZ5WWFCUWtxWVRJK0pFbU5UOHFuTDJDNHE2cnplVTJm?=
 =?utf-8?B?RnpnTXkrRzdVTVBPUjlKQVpjU05CUElOcytndEM1a3VXUlpSTER4VERWSmNm?=
 =?utf-8?B?K0MyR0NlZ29heS8ydndKK21uV2pGSUFiaGlZYXNhUkdNTVF4ZFVuZkw5VVFP?=
 =?utf-8?B?TWZIOUtON3E4Y3JYTlpwc3ErWStoTlFYMFdyUHQ0dGY0ZnpTQ2dLdzFQTTdt?=
 =?utf-8?B?dVNHMmp3ajJsNkhJamFSbjVwc3llRXoxTlpYQmg3bllna0F6MWcyYS9tQzJC?=
 =?utf-8?B?SFhiR2VKUzFSK1FPZThNT2JxV1Rha3dsOGJubXRncVV1Nm1Iem1PN2hteDg1?=
 =?utf-8?B?NFdqWUVwTUJzM1A0cjBzL2VoTUd4cm03TXJXZDJvOGo2ZTk4Sk5RUlRNeWxX?=
 =?utf-8?B?U2NtR3NHZ3RKRk1ZZ001d21CMHBlS3drK3VBSDMvU0xiaStqdkxIWktwdExl?=
 =?utf-8?B?L3VuTHZEUnNkSW5ZdVY0YllMYzBBSmtZRHZ3YTFxamRiN0FEUlo1NVpzUGVO?=
 =?utf-8?B?NkdPeXhFLzV3ODlwcGZpcHRYa3pLcVduV0Z1WlZubWNtcnlOVmFyb0kvQk9J?=
 =?utf-8?B?WVhyTU1DNi82ZGtjRE5IWWhaaGZta0l0UWpuWVhqQkF3eWd5cU5QamZQTVBl?=
 =?utf-8?B?cENsdzU0QnViMW5XcGk4N1NaQVpqYVVBY3JjdDRPb0w0QmFyWmxkdXFmNGdO?=
 =?utf-8?B?ZGk0Ly9rWVpoa0dMRnh2ejBaejRJbUorVDZyV2xmQ2Z1WW1FczNBZEQyNVly?=
 =?utf-8?B?Qml3Wm8zaVZwNG5RbG5HUUJXdVJVbmViTmpBNm5HdWU3alYvcGxuZFNVSzl6?=
 =?utf-8?B?Q1htRmVEOVRhcVdiS1hnamd1TnppSXBieUR1OTlBVXZzRFRMc3BaT0RmNUpL?=
 =?utf-8?B?N0lIa2JWRWFrUkh6cTMremxUNmJ2Z29JYlRUbDB5MVdBeXo4ZVc4U1NyTWtS?=
 =?utf-8?B?NlR1Wno0MmtYU1J4UDQ3MTRSY1dvSzZnZEhBdFlkbk8xc0cwd244T3l6eE00?=
 =?utf-8?B?M1lBSDJGTXRCQll2Y1JFT0ZJYVQ2M0R3TDdQZlhWWE1zdEszNmdoNFVPSWV2?=
 =?utf-8?B?M1BoTWlwa3hiVVVPdFJhSGYyYnIxQnlxTjR2T1RKYnZKQVRUMHhXUFpIMW50?=
 =?utf-8?B?U293VUhJM3FxNzZGdkxCS0s5TkMwVUVkYURVZnBFRjMvRlprT1ZwVzIzRzRo?=
 =?utf-8?B?TkV1MEUwclNjdSsyYW93N3ZITm1DV0R0VWRLVU5WYXhWMDh4YzJVM1VMNmF2?=
 =?utf-8?B?RG4yQU1YVVJEQjZRZ05YelRycEowdE9DdjJJQ1BDTUxWVVhSdkM5YVZpbmFL?=
 =?utf-8?B?dVFVQ2UzWFlnczFpZ3B0Mk4wQnhjSGNXTFBFUTlubXlqVHFKbFNDVkd4TVFs?=
 =?utf-8?B?SXlHT3BORVFkTk41REcwRnVDOWFwdGJ0bjBFZGtaaTJWTmRSdzlvUDNsR0Jl?=
 =?utf-8?B?OUtTQkVlN2J6NkZ3V1BVVFpGMmhjV0lXaVlMdEVLOG8rZ2E5NlgyaWxDOHVs?=
 =?utf-8?B?MGR5TXRoUHBlZlVxVlR3Z0UrZFh6NWlob2VCVlNYMHR0MS90dC9nRmdBMWJy?=
 =?utf-8?B?NFdXZU1rQmNleVl5ek5TL1ZUVDBaanBjRUZUZDl3S3NrOUl4aGtqSVhTdGp0?=
 =?utf-8?B?c1FubUZKN3ZuaUNWNnVkOFdZUHJnMmoyZzdtOW0zYStlUjcwZVJEcko5TUcv?=
 =?utf-8?B?SlFCNFpkOXMvQjBYdjBSeEVIRDZrQlpEVGlsRlVSWHdlbnhLa2IzRUExOWxF?=
 =?utf-8?B?MEpkTEF2b2NwWGJFTlY5TmNGODlaL2N0MmxwOGMyWkludzJrMnFrVFhHd2xH?=
 =?utf-8?B?aW84cWhUVzlEaFY3cHZtUXozai8xa001M1JIV1hmS2F0R2c1UmlScjlIbVJK?=
 =?utf-8?B?dld2dzRXbjNVVVRvdzVIVEhzbTdBWnRkWEczNlFqS0Rlbk9IdDhPVTRsSnBl?=
 =?utf-8?B?d0lIWTBQVlNwUk1MTm9TZ2tyM0ViTjB3a3NMdjRhNjg1aE5UMldteXlxako5?=
 =?utf-8?B?V3RmdDlkRzErdFdnVThSNVV2ajFGenFRTkxyWHlPVUhQbnBWSG9uSlhkUUx2?=
 =?utf-8?B?WVJYRkZTemU0M2lKYUE4bnJXV2oyeWVLQUNJS3prN1BJM3dnVGNOc2ZDUUJY?=
 =?utf-8?B?Mm9hbUJWRU9xM01EdTZ4eEdvdUVXZTROdkF0S3FuaWZYeHBSS2ZSeTZKUWk3?=
 =?utf-8?B?dGhleEhkbm1VTVRPdzZWMDFNajZKZkdROXY4QUdSblJuazlTWllOSnBSb1pE?=
 =?utf-8?B?YjJXOEk1R1ZJbTc1Nkgra2lzcWZFWTFRMCtlcldLNHQ1aDQwQWVUQkFsRlNR?=
 =?utf-8?B?MWUrTnpIZzBqbGJpNFI5bmU3bTQwYkt6Tk8vNHd4eS8wYkxManlBdz09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d4bf432e-e965-441b-17b3-08df55c6dbc4
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:34:29.1900
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xhiUgrJICehozQTfpkLTHjwHo+1M408cXFGIhCg2bFaEfOlXcnWOXYabjPISCjqYIzQUzEXBCqj2EiCEKu9oJw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSMPR02MB11193

And move the status property last of the properties in nodes, to make
the nodes easier to follow. Fixes warnings from dt-check-style in
strict mode like:

  samsung/exynos3250-rinato.dts:131: [required-blank-lines] child node must be preceded by a blank line
  samsung/exynos3250-rinato.dts:143: [required-blank-lines] "status" must be preceded by a blank line

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250-rinato.dts | 30 ++++++++++++++++++++-----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250-rinato.dts b/arch/arm/boot/dts/samsung/exynos3250-rinato.dts
index fa983b732898..a4983961f6ad 100644
--- a/arch/arm/boot/dts/samsung/exynos3250-rinato.dts
+++ b/arch/arm/boot/dts/samsung/exynos3250-rinato.dts
@@ -78,6 +78,7 @@ extcon {
 
 			regulators {
 				compatible = "maxim,max77836-regulator";
+
 				safeout_reg: SAFEOUT {
 					regulator-name = "SAFEOUT";
 				};
@@ -128,6 +129,7 @@ map0 {
 					cooling-device = <&cpu0 5 5>,
 							 <&cpu1 5 5>;
 				};
+
 				map1 {
 					/* Corresponds to 200MHz */
 					cooling-device = <&cpu0 8 8>,
@@ -140,10 +142,11 @@ map1 {
 
 &adc {
 	vdd-supply = <&ldo3_reg>;
-	status = "okay";
 	assigned-clocks = <&cmu CLK_SCLK_TSADC>;
 	assigned-clock-rates = <6000000>;
 
+	status = "okay";
+
 	thermistor-ap {
 		compatible = "murata,ncp15wb473";
 		pullup-uv = <1800000>;
@@ -164,47 +167,56 @@ thermistor-battery {
 &bus_dmc {
 	devfreq-events = <&ppmu_dmc0_3>, <&ppmu_dmc1_3>;
 	vdd-supply = <&buck1_reg>;
+
 	status = "okay";
 };
 
 &bus_leftbus {
 	devfreq-events = <&ppmu_leftbus_3>, <&ppmu_rightbus_3>;
 	vdd-supply = <&buck3_reg>;
+
 	status = "okay";
 };
 
 &bus_rightbus {
 	devfreq = <&bus_leftbus>;
+
 	status = "okay";
 };
 
 &bus_lcd0 {
 	devfreq = <&bus_leftbus>;
+
 	status = "okay";
 };
 
 &bus_fsys {
 	devfreq = <&bus_leftbus>;
+
 	status = "okay";
 };
 
 &bus_mcuisp {
 	devfreq = <&bus_leftbus>;
+
 	status = "okay";
 };
 
 &bus_isp {
 	devfreq = <&bus_leftbus>;
+
 	status = "okay";
 };
 
 &bus_peril {
 	devfreq = <&bus_leftbus>;
+
 	status = "okay";
 };
 
 &bus_mfc {
 	devfreq = <&bus_leftbus>;
+
 	status = "okay";
 };
 
@@ -217,14 +229,16 @@ &cpu0 {
 };
 
 &exynos_usbphy {
-	status = "okay";
 	vbus-supply = <&safeout_reg>;
+
+	status = "okay";
 };
 
 &hsotg {
 	vusb_d-supply = <&ldo15_reg>;
 	vusb_a-supply = <&ldo12_reg>;
 	dr_mode = "peripheral";
+
 	status = "okay";
 };
 
@@ -234,6 +248,7 @@ &dsi_0 {
 	samsung,burst-clock-frequency = <250000000>;
 	samsung,esc-clock-frequency = <20000000>;
 	samsung,pll-clock-frequency = <24000000>;
+
 	status = "okay";
 
 	panel@0 {
@@ -259,6 +274,7 @@ i80-if-timings {
 
 &gpu {
 	mali-supply = <&buck3_reg>;
+
 	status = "okay";
 };
 
@@ -266,6 +282,7 @@ &i2c_0 {
 	samsung,i2c-sda-delay = <100>;
 	samsung,i2c-slave-addr = <0x10>;
 	samsung,i2c-max-bus-freq = <100000>;
+
 	status = "okay";
 
 	pmic@66 {
@@ -595,6 +612,7 @@ &i2c_1 {
 	samsung,i2c-sda-delay = <100>;
 	samsung,i2c-slave-addr = <0x10>;
 	samsung,i2c-max-bus-freq = <400000>;
+
 	status = "okay";
 
 	fuelgauge@36 {
@@ -629,15 +647,13 @@ &mshc_0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&sd0_cmd &sd0_bus1 &sd0_bus4 &sd0_bus8>;
 	bus-width = <8>;
+
 	status = "okay";
 };
 
 &mshc_1 {
-	status = "okay";
-
 	#address-cells = <1>;
 	#size-cells = <0>;
-
 	non-removable;
 	cap-sd-highspeed;
 	cap-sdio-irq;
@@ -650,6 +666,7 @@ &mshc_1 {
 	bus-width = <4>;
 
 	mmc-pwrseq = <&wlan_pwrseq>;
+	status = "okay";
 
 	brcmf: wifi@1 {
 		compatible = "brcm,bcm4334-fmac", "brcm,bcm4329-fmac";
@@ -664,6 +681,7 @@ brcmf: wifi@1 {
 &serial_0 {
 	assigned-clocks = <&cmu CLK_SCLK_UART0>;
 	assigned-clock-rates = <100000000>;
+
 	status = "okay";
 
 	bluetooth {
@@ -682,12 +700,14 @@ &serial_1 {
 
 &tmu {
 	vtmu-supply = <&ldo7_reg>;
+
 	status = "okay";
 };
 
 &rtc {
 	clocks = <&cmu CLK_RTC>, <&s2mps14_osc S2MPS11_CLK_AP>;
 	clock-names = "rtc", "rtc_src";
+
 	status = "okay";
 };
 

-- 
2.43.0

