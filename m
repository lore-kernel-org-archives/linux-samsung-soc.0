Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796801683;
	b=k8YXRl7fQ7xXt9D467Olv595UB3S/HKJorTPXyOrjnvrwLGJh0A0+XKtas495BiwC0Ua
	 r9HpVrcY1lMKREe931syMJmehBGFAniZ6AwE9pbI9BsNkVucMduk20dLZaG58KWLXGqN8
	 Qo8QMf+BSkZJHLT3i548NfyvP3mmUP3LWHBNAhQlef6EWEt58AMDZJmLlrwJNXWtr8DSl
	 Ij+3r6wWIdkqpd2/5RaB2oRY52WLZiyxENkKaV2Ap6Q7Nxu424w7Y45sXAWkcot+J8xwN
	 ndsjS700+oXvBlOSNsqCTNTZMovWdyA51CKoW2huQnRHoglSAqg+SVhCEb57W+s4Hcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801683;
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
	bh=K3qwnBSfOOMPBddrDI2c1pE4ianKnFLdzrt94yWbNCc=;
	b=GcsmJR3czOG4U4/kTlEvW214u73gYVwYKvk/27/X6GpV6lysYr3etiyXQ2aex0Vu77d7
	 mHgV5RiUx8FkBTYnJa2HiOMOO0v016pKlPTpNsV9safSBem2fLvwzahn20KMNM3Nz+QfZ
	 8/eHfsWisXPRc6//4caiOnq4qnD3tj5UtWJJwgyaUfzu6FeI9+FhTGVBrdCYrxCpBiXIy
	 CtrUkmSASebo93LmVFLtUjgdPYux4rZZsrfRPgfI7b4ODHgZrR1mxgYx8HkfflfYMwL48
	 oaoxzvQd2nGFvz6Hobma8OSKB3Fbi1fVObmDbBqp8V06tdDi7IPpM3IRDJMiywT20Cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=JngpBxcc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.44
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012044.outbound.protection.outlook.com [52.101.66.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BA6260A5BDF;
	Wed,  9 Dec 2026 07:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BA6260A5BDF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=JngpBxcc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O0Of0fmrA0fwNOxGRJUr/I2h+fGJ2TshVUxARYJXBaPnCfx6No2pyVXdqM4CzxXbGjCSzt8dARqE1Ox7jqntmc4ZOlHXJqRwmjUD5H72NyOmPbJxWNj+rlFt2lfupkB1ix33/LbWfiZ5yk0PtxKvMOfefOJre/5pzos2zyZSVWxgWr7wQtA45BPHAZI7REEMRDqh71zgCL0Tb+4K+5EiOM7ppe2f+EeAUggfe4Rq8SyVUyqVINK3yiscbqSHwjCiNpElXnp/nP7QmTG1T3dOdwBBO77Aj+Y9PXxL4HUd26tfQILrO/3aECqOSwf5c+OczMkSk/ZVg9Pzf9E5I8afDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=K3qwnBSfOOMPBddrDI2c1pE4ianKnFLdzrt94yWbNCc=;
 b=n5TpiW0K3czibhryS2lU7H1OIgThZ0gpB/z7XORl/ZYydTcVvKn7mG6ufNoSBNc/ucgpbOEefXY8HpCvJLWuyIZ4hqDulNbEsvaYn5SUlUylulF+liB9q+Yxa5C4GsYy36lx5LME23GmisM1mWWcS17RxUagf1EmSUQ4QLj9rmFHvE+Q+j802XSFSHztpbdHWg06VermeIwXeWJcSfOS41MoWPaf5GJdlMI60uYVUF/jGVcIph0ztc9EClSTdET5kaq97HpFcRk9nGEExxRPZIaVgpdlQBUGo+0SBEZjkXZPh8o4xk7f68aCZn/SamCpkCEnQ43SKgSkygtKHpgrTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=K3qwnBSfOOMPBddrDI2c1pE4ianKnFLdzrt94yWbNCc=;
 b=JngpBxccwJujIN4jda4S+mmW8wRtcuQxo4k+O/22fpgp6Mb+BEfn4sF2ezSxL47zu4G4GWzzmo/c+hg7NIFrAKDKU4tgN2HotU9Dn75WpqoKWnqsUDXKiKFjuJm5piM0NUUzX3ATp6WagP6TyxOZbQuLQvEtjHAVPvtOxgpsIGE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by PAVPR02MB9865.eurprd02.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 07:34:38 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 07:34:38 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Wed, 09 Dec 2026 08:33:18 +0100
Subject: [PATCH v2 15/22] ARM: dts: samsung: exynos3250-artik5: sort all
 nodes
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-exynos-arm-cleanup2-v2-15-7c2183eddaed@grimler.se>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4684; i=henrik@grimler.se;
 h=from:subject:message-id; bh=M0QK3ThqpZnJCHZzLc5f6TPL3EN8sKTiU81Ld3tKAPk=;
 b=owEBbQGS/pANAwAKAbAHbkkLcWFrAcsmYgBrGQRp2fr/Ly2+C8CVBOJqgIJWmUHUXZck0/36O
 sV3J6zNdk2JATMEAAEKAB0WIQQsfymul4kfZBmp4s2wB25JC3FhawUCaxkEaQAKCRCwB25JC3Fh
 axczB/4lEm+ATHvRQoZUAuL+QemRvI2x/LiqbVn1YcVHHY4FUX6Gfh8DaVd3ifFNS948Zbtxd31
 4YAhMMoi1gitoOf9Lmsdbh7xD2zgRJrYs4nSdK2pm2VdUUzg4PfMQl5MIhkH9nrmmDXh9kkXOAZ
 Ft1/swn6pyLtuB59z2b9rMRA1zrZmifptpJypnkh1tefBfJ6SKbETXAJBGWpAn0kfU3AwG8NjEz
 VSqrSeRd7E27FDg/eZTTQB5SJEo+9Pzkk3opbEKrGmzJJgtxL8DPiGYmXQkOgYevHW7R0chG6Vm
 r2B91FeeFaLVnsKOMzYWUfDKi7e2FaY4gp1OF7K995pyWrVV
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: MM0P280CA0081.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:190:8::31) To PR3PR02MB6107.eurprd02.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|PAVPR02MB9865:EE_
X-MS-PublicTrafficType: Email
client-request-id: 73719e91-c2eb-4bad-97ee-20ca4e5e6b9a
request-id: e38db69e-b11e-4134-211f-08df55c6e141
X-MS-Office365-Filtering-Correlation-Id: e38db69e-b11e-4134-211f-08df55c6e141
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|56012099006|11063799006|22082099003|18002099003|3023799007|10067099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	0yuMy3iyD72Xh34RMvmppdBUy7/WsW3wdJpcpZ6CkbATysEZqt0ekcTj83Y80KAvvJynp9o4iq6HsjiEstzBsrwAui81bU+ww8EOP0J2vPOAxi0uQWVjp8vez2gS9wf07k6OOGaC9Fw5rWQ1I8LM2vFY2kz5+vN1mArbW0APuKw/3SImf5erNqWM8AEI8vsIWLnjINcvPxBWdFtMx3Zej5V0QS7t1gLDkTRlQUG5aaZdj/xOt8tEKx3wbfGwxhYjitgELOhri2l7BT4rq0cvtSceikJTv8cKVj5575BByVF1XzRYPXvV45x94BKvqpSaS77PyItesQUtzi3W+Eaq0WElKloFgcs5G6MQbMEizForH5cbllvOufneWa4WSN2q9l0wOwpv16XY/ZM9AxuyDReOkP+UpFycckDbd2fx/ALMNl/GoEbwwFD31SNMDGjiDbl0Q6j7DwEDQTDbzG21tC0oVdukh+CxQYRPw5UK4nQS8t+6DFZzwSarOL1hhHRM/POINLE2c0Esc/b0tP1BSE/YfeHx1iiJ8wteXZ67iDdkD81fCrdCp/yUI4PeDxxsMzG/KoQ5VWXo0463OdPpwXKh/wJ8GEElnPLAYOkuNW+pq1u6/5hvHtq1ExRz9JwcUTcqo+fDHQ25m/gAcql/kQpuIBoYmMBWuF771gTYNRw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(56012099006)(11063799006)(22082099003)(18002099003)(3023799007)(10067099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QmdyM3UwOWtuV3ZUYjNteVhIV1hjUGk3dGVrK3h2dDdnMHExZUNUaklZTVor?=
 =?utf-8?B?T3IrRm5NU2ZrVGlqb1Z4K01lRkVTa2k2YS9hZ2QyREx3VDNxOG1TMjVGV2li?=
 =?utf-8?B?UjFuQnFJWGRxZTdzaTdCeUdJeFdkci8yT05TTDRqWGVBZmw0Z1Y4NEZRYzBw?=
 =?utf-8?B?TWFlSy9jTWFra3Jpa1ErMkp4a01mQVozV2IzSGJBenNkQzBaV2xLaE1YVzVm?=
 =?utf-8?B?V1BKSzBRYXl3d3hxZUxiZThRWkU4TFQwelJ0R01wZDZXZHU3UG5QK0FqaGdt?=
 =?utf-8?B?MEg4QkM2RWZkTXQxbTlMMktNeEdUeEdNeXBWRW9NUVd6eEYyZ01UbWEyWHZ4?=
 =?utf-8?B?WDZpdzVUNVl0aGZmNDFRdFBBZmkrYW5EMGVaU0ZxeVAvOW1Hd2NhamVoUlV0?=
 =?utf-8?B?OEg3aEdNQU0vYjlkOXR6SHV6K3NFb3o5cmw2cU1OTlVMamNnZ1BFUUhYT0VF?=
 =?utf-8?B?dG01aTIvZDR5Y2pCTkxUdlBXWjNsQmtpZlg4MHdHWldYMnZPdEVzRFdlbytR?=
 =?utf-8?B?ZEhqYzJMcTB4UXk1YitNd2JRTzhpc2EvcElmaHNvVFA2R0tKNmZpcDg5RVY1?=
 =?utf-8?B?QVE0clNYcjhYUGJ2MGZuVHBnM2NBbXRYY3k4ay9lWXNGQXNYYjRuQmgwMHNN?=
 =?utf-8?B?cGFlVTU3TlpHaUcvMHFHQ2dHR1Mwcm1HUFJ2dG0yUHNGK1JlRVhGV1pocldB?=
 =?utf-8?B?MEtGVTRKZXZMSWJZb0FCNmJ6YkxadmJZaVZkdXZOT0tCcXhkZ2V5N1ptMndm?=
 =?utf-8?B?cTMxYytGbVdhK0JzT0p3UVNFc0hrWVlZdEhLa3ltT2FiZUlqc1NLaGZDSDdI?=
 =?utf-8?B?ZDJEbTJnMXNLNTBLdHFNMzBxMUF6THpVaGdORWFqTzV6YjQrVkZxdWtNUVA4?=
 =?utf-8?B?ZGlvcmlFeU9DWFJFeUdVSjlWcVNNZUd2WTNwelJZYmc2K1hadnRDYkFvQk5N?=
 =?utf-8?B?SGRDV3hOSGgyRVp3dDV0MHAydTh6UkhBUVorb1AzcVZ3dkdlWE82V2F6YU95?=
 =?utf-8?B?eklEVVJCWHBYRm1ENkpqdHpnblpabStkREd6WDl5a0NzaGxJd2NIbThKRXox?=
 =?utf-8?B?YktCUkpZOEprWVA5SDRNOHVsUE5UbFloRUZFL0dtRjBIOG5nbTRFemtML0Jo?=
 =?utf-8?B?QmtmNG1DK0svZ0cxZnNzT1M5OTFjbDc2NDZyUWRQb21VT0cvZStoK2F2Y016?=
 =?utf-8?B?WVhWRTViNk9lNWNnUzAxMjRvUmZVM280aDB3MzRnek0vbXMrLzFCTFRsak5w?=
 =?utf-8?B?ZHhPRnV0UkJza0FoQlQ5V1dlUFNmTU9FK2ZhbVVzRm51a25TZmFnZ2ZkdWtr?=
 =?utf-8?B?SlRCYWx5bWVsRThFSGpoQm5ocnhIVTI5ZGF5eElGNW1IbGkwUnFVa0ppbFJN?=
 =?utf-8?B?MXhWTTZHWXhLVVVKd29VNjFLUTNjN1hyQWtUWnRaWGg2cWdLZ3BiYng5bUEz?=
 =?utf-8?B?bU4xZUtFRW1xMDBxeExkZE5Bb05jcjZRWkJMZnRvbFoyOGdjNjB6U0RXZXJX?=
 =?utf-8?B?dGxxcUg5QmJsNDBMbjFFaFRtVzVjOTJCVnJRMGlrRW1oWXA4RkVPWEJubElz?=
 =?utf-8?B?Nm5BWnlndlViY1RCRDlib1ZadU02RHF0SEk5d1owUHVhYndYdm8zdEJFaUd2?=
 =?utf-8?B?NXBXUEx6a2UyZVdwaXVBTFVsS3BtcUhKcDhBRzU4SjJHU2hTbWxXN2pKZWg3?=
 =?utf-8?B?NklmVkc5a3RORXdndXhaQ1Z6WTVja1pRbkl6Tlp4MjZjRjFTRFE0amxJcEpy?=
 =?utf-8?B?UkFsaWxjcW1zNTJlcmtSL3QvL0h4ckgvUlhNc0hUOXIxdnY0QUhtTVAzbHpR?=
 =?utf-8?B?Nm9Ma095bnQ5Vk9kN1BHUVhpM2FyWGtVMnQxNzB1Ylh6MXJiZmxWTTJrL0ZP?=
 =?utf-8?B?ck9UQW1pclRJRkdQR25EUE9aSlZyTm11RjNKL0FUV2M0Qk9HMGIwSVA4MUpp?=
 =?utf-8?B?cGEzTEVkZ20rb243Mk9ZanQvWGRrNUVkd3V6cHI4MzFtRUN0OUJrSDhWS3dI?=
 =?utf-8?B?OTFwUHFUVFpHcWhPNk5heDdpbnI2cSswNUVxSXFEL1lCbWpDMTdIbjB5U2VS?=
 =?utf-8?B?dUJJcFUwcmdqbENVNXhYYW14NGc1ZldORUpoU2FiMGxyZloxZ3lJVWl0OWU3?=
 =?utf-8?B?V2FjdVRoS3VXZ2lUV1E2bWllUHZ5TlZkNWRZWjJLSE5jWjV2ZzlwNTVsTlVx?=
 =?utf-8?B?M1JHOXBJZ3JOZEVCRVhGSGF4bmlWaGFWMDUxcjdnRjN1WVBjRzY2YTVwZ2dY?=
 =?utf-8?B?Y0lHMmpMZFIwWkdZTWFmY1hucVJ0dkNaQmZpMkZ6TER0dUJDNkU3ZFFRTzJC?=
 =?utf-8?B?UlZnYmh6Mk8zczlEYTdHZVljOUdYY3JFMVNlbERNZFFtSmoxdVFTQT09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e38db69e-b11e-4134-211f-08df55c6e141
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:34:38.4549
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mv6yrQHqhM9wtaAJuT7CKNRwPV9GdIvgnRrT4nyzF5jobk19wanO+wiOwuygXJFuDrYiSmCuk4vDesK6QrybfQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR02MB9865

Nodes should be sorted by reg address, or alphabetically by name in
the absence of a reg. Move around artik5's nodes to achieve it.
Fixes warnings from dt-check-style in strict mode like:

  samsung/exynos3250-artik5.dtsi:384: [child-name-order] child node 's2mps14-irq-pins' out of name order
  samsung/exynos3250-artik5.dtsi:389: [child-name-order] child node 'bthostwake-pins' out of name order

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi | 112 +++++++++++------------
 1 file changed, 56 insertions(+), 56 deletions(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi b/arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi
index b05ee1acab0e..05095b210c52 100644
--- a/arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi
+++ b/arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi
@@ -26,16 +26,16 @@ chosen {
 		stdout-path = &serial_2;
 	};
 
-	memory@40000000 {
-		device_type = "memory";
-		reg = <0x40000000 0x1f800000>;
-	};
-
 	firmware@205f000 {
 		compatible = "samsung,secure-firmware";
 		reg = <0x0205f000 0x1000>;
 	};
 
+	memory@40000000 {
+		device_type = "memory";
+		reg = <0x40000000 0x1f800000>;
+	};
+
 	thermal-zones {
 		cpu_thermal: cpu-thermal {
 			cooling-maps {
@@ -98,6 +98,44 @@ s2mps14_osc: clocks {
 		};
 
 		regulators {
+			buck1_reg: BUCK1 {
+				/* VDD_MIF */
+				regulator-name = "VBUCK1_1.0V";
+				regulator-min-microvolt = <800000>;
+				regulator-max-microvolt = <1000000>;
+				regulator-always-on;
+			};
+
+			buck2_reg: BUCK2 {
+				/* VDD_CPU */
+				regulator-name = "VBUCK2_1.2V";
+				regulator-min-microvolt = <850000>;
+				regulator-max-microvolt = <1200000>;
+				regulator-always-on;
+			};
+
+			buck3_reg: BUCK3 {
+				/* VDD_G3D */
+				regulator-name = "VBUCK3_1.0V";
+				regulator-min-microvolt = <850000>;
+				regulator-max-microvolt = <1000000>;
+				regulator-always-on;
+			};
+
+			buck4_reg: BUCK4 {
+				regulator-name = "VBUCK4_1.95V";
+				regulator-min-microvolt = <1950000>;
+				regulator-max-microvolt = <1950000>;
+				regulator-always-on;
+			};
+
+			buck5_reg: BUCK5 {
+				regulator-name = "VBUCK5_1.35V";
+				regulator-min-microvolt = <1350000>;
+				regulator-max-microvolt = <1350000>;
+				regulator-always-on;
+			};
+
 			ldo1_reg: LDO1 {
 				/* VDD_ALIVE15x */
 				regulator-name = "VLDO1_1.0V";
@@ -278,44 +316,6 @@ ldo25_reg: LDO25 {
 				regulator-min-microvolt = <3000000>;
 				regulator-max-microvolt = <3000000>;
 			};
-
-			buck1_reg: BUCK1 {
-				/* VDD_MIF */
-				regulator-name = "VBUCK1_1.0V";
-				regulator-min-microvolt = <800000>;
-				regulator-max-microvolt = <1000000>;
-				regulator-always-on;
-			};
-
-			buck2_reg: BUCK2 {
-				/* VDD_CPU */
-				regulator-name = "VBUCK2_1.2V";
-				regulator-min-microvolt = <850000>;
-				regulator-max-microvolt = <1200000>;
-				regulator-always-on;
-			};
-
-			buck3_reg: BUCK3 {
-				/* VDD_G3D */
-				regulator-name = "VBUCK3_1.0V";
-				regulator-min-microvolt = <850000>;
-				regulator-max-microvolt = <1000000>;
-				regulator-always-on;
-			};
-
-			buck4_reg: BUCK4 {
-				regulator-name = "VBUCK4_1.95V";
-				regulator-min-microvolt = <1950000>;
-				regulator-max-microvolt = <1950000>;
-				regulator-always-on;
-			};
-
-			buck5_reg: BUCK5 {
-				regulator-name = "VBUCK5_1.35V";
-				regulator-min-microvolt = <1350000>;
-				regulator-max-microvolt = <1350000>;
-				regulator-always-on;
-			};
 		};
 	};
 };
@@ -373,19 +373,6 @@ bten: bten-pins {
 		samsung,pin-pud-pdn = <EXYNOS_PIN_PULL_DOWN>;
 	};
 
-	wlanen: wlanen-pins {
-		samsung,pins = "gpx2-3";
-		samsung,pin-function = <EXYNOS_PIN_FUNC_OUTPUT>;
-		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
-		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV3>;
-		samsung,pin-val = <1>;
-	};
-
-	s2mps14_irq: s2mps14-irq-pins {
-		samsung,pins = "gpx3-5";
-		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
-	};
-
 	bthostwake: bthostwake-pins {
 		samsung,pins = "gpx3-6";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_INPUT>;
@@ -401,6 +388,19 @@ btwake: btwake-pins {
 		samsung,pin-con-pdn = <EXYNOS_PIN_PDN_OUT0>;
 		samsung,pin-pud-pdn = <EXYNOS_PIN_PULL_DOWN>;
 	};
+
+	s2mps14_irq: s2mps14-irq-pins {
+		samsung,pins = "gpx3-5";
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
+	};
+
+	wlanen: wlanen-pins {
+		samsung,pins = "gpx2-3";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_OUTPUT>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
+		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV3>;
+		samsung,pin-val = <1>;
+	};
 };
 
 &rtc {

-- 
2.43.0

