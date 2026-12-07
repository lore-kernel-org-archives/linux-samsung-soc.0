Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796632675;
	b=1IoRhJ9Q42OHd9oHZdFnXVAkeIcJpb4GIRiRg8euR6GUUVbanL5s9/MwtCeMbchia19X
	 v16anEmZn7Zuukzz7YAeSSVI3qSVT1+UCwjCVvsEzg6OcMwGKNLoVKrmL7osjIIfk1DWp
	 kSaOZhGRkNPJu2FGx/73hAWMJJzGAgTYqFxkYfRd2JbZysRKzuVbI0RqOh9Xyo+tuH3Dk
	 XL7/QkXAenLj38Mil3xPwqt2Zdynq+Cy1RGgbyZ7qTfPoziu/jrmwiCHnUM1m8xAuLyEO
	 oFM2FHKCIFIBeQLVk8FdI5x4nEhyjj+fFzvdsIN37nH2+aOoY4eMY64Hsg6uJsS2Row==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632675;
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
	bh=Qxiu/y5F60N8mvX9VhPazAgFxvUpAHaEEi0epb9aaNo=;
	b=VcCdGEuyadheVEDzYilg1X/TQTu+DSsYw9KbvMWI9lgfB+wZ7tqMMMXAW2ry1bI/CcrX
	 nfE2+qtaBRQyLWX9p8YHPVEWwyWQRz2HTop7ZmVWknq/8wlb1oQsaDAcR1zgueqa2699H
	 D/Ulumbf61SygppGqxlpsBte6OnJjrITs7s1l6YRqDs0eNcI00Swa7NbhZdSOxWP5qYu3
	 0XlPGbTiXEtd32UAa1OSxuTcXuHeCC6OAkjQlxfjDUVD+m54FFQT1JLofHJ5rn2EuLKf7
	 LepJp7Gj9qCxTrzlxCbTSMEBzki3EVl/wchy5w0I7O5CBUc3kUNgfjl6i/azURRYMaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=qJrY8sAz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.36
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012036.outbound.protection.outlook.com [52.101.66.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EDD5606A680;
	Mon,  7 Dec 2026 08:37:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EDD5606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=qJrY8sAz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q1jCgZEdG34/cd1IRNdp5iEKg6Md7LKmMpz7OzdaFf5znQ35HdrhDngElCjfdSRBffNYDO9S+12QIhLaY91cUrYVugpx7gsHqSI0mauiL+LYTLuN2xpCsDz4a4FT4mtpV2NXJUFZyDft0ISMGZ5yoVMZ/Lus19w/Bjl8Nan0eQFoXMasiNjcblT03UMak7oc0YXC8e9ZYdtjMzxkHbXYZEkjOVDreCMzMkKePqhn0QzsJlcznrZf/WEZAbN5u3GhHJCA70LmKkOXe4vRwav0DBCHZiouYvUyuFseKzmOdxIzkwuSVY2HpzzaNoB1nA3vRD2XP9G4ksIGs4s7s6za7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Qxiu/y5F60N8mvX9VhPazAgFxvUpAHaEEi0epb9aaNo=;
 b=o9lu23a/ofgdPg/5HhtjWaRyibUp1PBw5FyGBrGqIuU32VVzLEDLkMbrbmBuKegtB0KiYJVA6EFNr/gTu8rUp/ZFCH3QYTS61lw80oEqN7DaFkPvStBWog1RKvDq9QMyKcONAS8cup26R70BoENtjR1iTnr7TOiblrROVDfUaMEskoqtQUpQRnPJpd62p3KP6fsjCYeeiUDZ91a/YawzPXBhxAfFXuTQOM4D7bm+R6IbJdaaF/coSNCrD8wVTQ7grn/Lk2P0Y91Umk0r5eUoJd3+vzOO5+lUI4VSKGVw7rPGQ43JluY6E0BWWQalYhx9ztx3sU4rs8x9l/kZnI02Yg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Qxiu/y5F60N8mvX9VhPazAgFxvUpAHaEEi0epb9aaNo=;
 b=qJrY8sAzqc401iXHawMrigb8jMbHnbzdeb9oLFyNsaAjLO1gcN2k7dvk3llvXacKlkQsswBO1S8KDmTMJXwYX9im/IM/3Ko8jOFyWKuov5uLP3c4Mw6eyRC8uG5AOkiUyaZtjctqXsyh5iab7M1EnDQWo1baXtgentSQyN3aLGo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by GVXPR02MB11039.eurprd02.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 08:37:51 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 08:37:51 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Mon, 07 Dec 2026 09:36:17 +0100
Subject: [PATCH 04/22] ARM: dts: samsung: exynos3250: sort all properties
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-exynos-arm-cleanup2-v1-4-d703c6e16ec3@grimler.se>
References: <20261207-exynos-arm-cleanup2-v1-0-d703c6e16ec3@grimler.se>
In-Reply-To: <20261207-exynos-arm-cleanup2-v1-0-d703c6e16ec3@grimler.se>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: kernel@axis.com, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Henrik Grimler <henrik.grimler@axis.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=10813; i=henrik@grimler.se;
 h=from:subject:message-id; bh=3yFuyK7zKs2r6sHknr1wBaibCIEu0jFDv+SAu8eRMdM=;
 b=owGbwMvMwMW4gT3Pk7swMZvxtFoSQ7ZYgYwjy8MsruB09WQjnnm1HZ9OTyr5GGrkO9csLXvh5
 8xcnT2djMYsDIxcDLJiiiw69ZrrpnfKp0iufHQWZhArE8gUBi5OAZjI0mT2v5Jm8nr+U99rvGlY
 +mGjpdeLtqatvT0GclFf969m2VdX0vjK4EJNCddZz/5TTLMTu5WKj8XfuTW1eNeRz//KnWMsAni
 me5esVZ9vprGh8K45x6MfnOGx5rJe3tzJURZfVtj+2i5z4Y/Op41azmFPdd40pCbG5R93veFnsP
 9Cqouqat5+p6exW5nLsiKM/pX5PzcOy9h+a9ajPlbx78H5NfyX0ityeY//3Lt4dumk2VXsltNTb
 od+Wn6n63feDq9y1dlNSSsEJjz6l3JbUftFV1PLgyDzdtUIq27ZhS6G21ti/a/xsb9remL46OQO
 /p23vNtkzPS6zTXyNfaynqxKfO/JGNn5b8aygpJfBb8B
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: GV2PEPF0004809A.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::46b) To PR3PR02MB6107.eurprd02.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|GVXPR02MB11039:EE_
X-MS-PublicTrafficType: Email
client-request-id: c59ab937-3bb6-4afc-a714-947d075efd98
request-id: c6db9614-4aed-4564-5cb5-08df543d60c6
X-MS-Office365-Filtering-Correlation-Id: c6db9614-4aed-4564-5cb5-08df543d60c6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|7416014|23010399003|376014|18002099003|22082099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021135927099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	vLJKB4AkPE+g31WUCX7EXlkv29Tch+pBI/YagP4BYPa01GKRcsM6Ai1reoF3F2W9Vi7gh3PQIEJcjSgk1yLxfspCtO3uWbQQizyDOT35hhYNYfkgFQj3ZF54SU4+YzTMPHTSfKHirGseIPXQ1MRlKsLyP/qe6JDzwn/Va7yeVdTSxuQhLZaf18nEvFkpXNuHucPEVJw/WyZBbfAVeGrgZ1J8YCxUjVKhltR/b3806ngh5OCHx4E3mm52c+sGSjgFYWhZdqAbSyUAQWUZUTKkQRHvuCy3FdWzEYeuP45ZJGr/i2lCQu3Ef1tS4gj1CEXC+ilgxVlqVvVIoHB0Lv37YKAiEu0K3CWg5UwFVb5Brx8TsOejvNBMiNwArQ3q3Hhzyqz+72qxjOxvpcDf1HWaNjll4alnPghmOGLe81VqFE4YkSkYGX8/TPSxGW7oNO/8guQDEQwDrFY7lVGvV/IrMLmjxNJB2Ehv7V+wZpkWZGhuxPBeQyPZrxY5zOBbjG6XrNcn2v5u46BfFXT9b1OR+KMRRbNxz0eDkewIP1dpDBJePEuRToqIIzMl5vNnpl94DBkALCMbUkASvAPclXkr90ex0fTREzVOYEAXl1VZudOHQ7/F6DNfutZ9ODKykHF73tgfIw9rwxwchlU3TFW40nnEOEUHMPAd+/iwMWn/Zbk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(7416014)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021135927099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?V25Obmdva1YzZUNHT2pnaVc2TkpTWVpWT3dlTXZZQlo0WGlrS3YweGxyOVlj?=
 =?utf-8?B?TjBMb3djOUtlRjRwL2pwSVhiUjJXZGtRQzViSUd0bFRDa3pPekUxNGVEMTA0?=
 =?utf-8?B?VkVBN0FvclArdG41NlJUaEdHWlMzNU43TW84R0EvRTBUYkxIaHBjK09rdjMy?=
 =?utf-8?B?ZWRQWlJrVjlIWENxdlA2VG1rZFRLREdYVHdlelQ5WG5LYmJwQTZhR2wxQWFM?=
 =?utf-8?B?R2J6SVIwVGM4UVhOa3dGQUxhNk9ZU0NnU09ZTEZwYzlxNTVuWlVBcDQ0YXhy?=
 =?utf-8?B?SFlkblRNWjBzTzlZc2JTRGdhVkNINzJYSEptN1phblQ5Q3h4SEY1Q1psN1d6?=
 =?utf-8?B?bzdpaVhYc1N1K1c1amtZaGl5enZ2Z1pDMEFxMmFkdjB3L0VIWlE0UXBIU2x0?=
 =?utf-8?B?R09DcGZUMUwrdnExOUtnNm0rbHlyY01TOWgveExVSjNYU0RDNi9MV2tGZ01v?=
 =?utf-8?B?S04xWDFMN0prTmZwZXRWWk5EMmx0MHB0ZjZaZndJZ01iVW5kR0tWQWVWc0Fa?=
 =?utf-8?B?cHJtbjVzSFNCWHVIZEVaZTRWQXk0anRmUmc0L0RUTm12SkxLb0hUVGxwSWh2?=
 =?utf-8?B?OXk4WUFrUmRHcitabXBrb1pZcnFidGRoK3J1QTQ0NlVFcXhnTkVDUEFxMHdq?=
 =?utf-8?B?bUhCbzArNllyUTVsVmlyWFc3Y0hxeWc5QlRYRWVhQmwvR0cxclljN1crS0R2?=
 =?utf-8?B?bStQZGIxSlpXdVBsUllFR3ZlMklNQUYxYkg1Nk9QcVZ5NTFldWdXRU1QTzQ0?=
 =?utf-8?B?OXg4UUIzU2hRRFpwVi8rNTB6TjZBNXdYNXhuSUFmbFVRU2t5Sk5sMy94N0pG?=
 =?utf-8?B?SmdPRUdUUStTYnRFM3ltbXNwNHJkelJ1eHQ4MFE0UUtRcUtuekdNT2JySVRz?=
 =?utf-8?B?T053ckFoOEtvVnpqV1dCSFowNjlCMjdmOXpoTXo0THFKS015NjNNZkNESml3?=
 =?utf-8?B?Yzh4K3BvUnFYcVp5QlhpNVNaODFKVTNPWmhENmxTTEVvczRSNWFKRXUwTmlI?=
 =?utf-8?B?OHMwdkNzSmJ1TjRoaHhqbnlVRU8rQVc5ZGlocW1FR1BuNnFaaEozZUpoSVhp?=
 =?utf-8?B?TmREcSsxbUprNzVlc2tOL2RtRmV3ZmlWVGdUSlNIYjQyRmdRUTJISk1HTlR3?=
 =?utf-8?B?bi9nUThTK1BNQWd5YnM3MG1vbEw2dEp0Z0JVTEhONlEwNEI2UlJqMTNEZVVU?=
 =?utf-8?B?VjhQNEJoSndCOHlsUmk3VEVNQTB5U05TTHRBWWhlY3lxZkhBci9TampCWlFY?=
 =?utf-8?B?VFRlY0pBaFMxQmYzaVYrK3BRUVFoSk1PQkdDUm9pUExIcERqYlVHYzdmdnB3?=
 =?utf-8?B?UGU3R1VhYW1Ib01USlRZQ0dseHIyYkxjbjBudVdiNmIxK0J4V2lYclU3dHI3?=
 =?utf-8?B?a21PN0J4WmFjekppKzlzVkQ2RU1qcFI5Rm51TUZuVEpzcG1zaTkzSklhekpn?=
 =?utf-8?B?bTdPRkY2V29NSkxvUEZjbk5sL3Iybkkva0JFeld3cGRLeVFpLzVGbFF4akdF?=
 =?utf-8?B?VXprbkgvRVBRc29VY2xvS3JQM01sZVBuU2VrWFU5UmhVamtsU3g1TGVmQzBY?=
 =?utf-8?B?SXY5TmdoTDBaYy9kR0NEbnA1aHFjYXZmb3RjeWlMeFIzc1pHR1BOcHVhbFNr?=
 =?utf-8?B?Z29PYU5XSDJIc0Fjbkp3ZnBsMXRodkM0bzZlRWgxZkpyK002dmRkSDkwVk9s?=
 =?utf-8?B?VHRYUzNhYmFzQXd6Y2hNYU1NdEJ1SURkSHlmSVVIVklHdjI3eTkxak4yQU9h?=
 =?utf-8?B?NHZJTUVMNllnanBxaVNFT2cvTnpFV0pBd25VV1FYZHdzVHVKOURLdlZSS1Ur?=
 =?utf-8?B?U2I2K1cxTDRlZ3orMFhBeVVtTWhSYU5hZWdVWDE3UDlvcFA4ZTVNTVFDc3JH?=
 =?utf-8?B?QUtFYkt1c3BQc3dydzBjY1ZzZGZoVGJNejFRYndIOW5XMHY2M3l4dmZmOVVS?=
 =?utf-8?B?SFJoSTgzMUxFbFp1VDZzZE5uUHg1YmN0cEdQVW9PM2N4dDZYbmNQVE1rK3pT?=
 =?utf-8?B?YTJ5YkpyWnZzK2o4eFZtSXNsMkxaOExubEQzY2V2REtDR1JuM29Uc1JOMDQy?=
 =?utf-8?B?ejVBUkNXTU9VVzRpY05wRFBBbUduaWFkeEdWMXFUanhBR2FmdVhMWjBObVYx?=
 =?utf-8?B?TEI3WnEyVmdIMmdZc1RaUlZTVWcvVU5JRXVoTDlsL2VIUW5iaExickVIMVdC?=
 =?utf-8?B?d1Fid2VPRVNZSVYxNVV6RHJjY2tJN2kwMUlSMG9reFd4TWpJZkRCdk1UditQ?=
 =?utf-8?B?VWloZHJ3QUZxbjVXT3hQQWhIWXltZ00rZlBaaXg0c3RwbmdvSDdTMXpzZURh?=
 =?utf-8?B?cSt5ZU1tRTVFTW9MMWlvQW1LaDlyU0RWSmJ5UVdwejV6QzRERzJXZz09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c6db9614-4aed-4564-5cb5-08df543d60c6
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:37:50.5571
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fH8H31J0DybbKwfR+SAMfXf06VsUP6ntrO1GbwkB/FDv6YEDn3fmawlrUrzkSZQS0jHKyjjFjDuXIEgQSApmXw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR02MB11039

compatible and reg should be places first, the vendor prefixed
properties be placed last before status, and the other properties be
sorted alphabetically. Fix it up, to make the nodes easier to follow,
and to fix warnings from dt-check-style in strict mode like:

  samsung/exynos3250.dtsi:382: [property-order] property 'ranges' out of canonical order (should sort before '#size-cells')
  samsung/exynos3250.dtsi:411: [property-order] property 'clock-names' must be placed after 'clocks'

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250.dtsi | 88 +++++++++++++++----------------
 1 file changed, 44 insertions(+), 44 deletions(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250.dtsi b/arch/arm/boot/dts/samsung/exynos3250.dtsi
index 1fde1bd1c386..d7398cf2facf 100644
--- a/arch/arm/boot/dts/samsung/exynos3250.dtsi
+++ b/arch/arm/boot/dts/samsung/exynos3250.dtsi
@@ -370,16 +370,16 @@ pmu {
 
 	soc: soc {
 		compatible = "simple-bus";
+		ranges;
 		#address-cells = <1>;
 		#size-cells = <1>;
-		ranges;
 
 		sram@2020000 {
 			compatible = "mmio-sram";
 			reg = <0x02020000 0x40000>;
+			ranges = <0 0x02020000 0x40000>;
 			#address-cells = <1>;
 			#size-cells = <1>;
-			ranges = <0 0x02020000 0x40000>;
 
 			smp-sram@0 {
 				compatible = "samsung,exynos4210-sysram";
@@ -408,8 +408,8 @@ pmu_system_controller: system-controller@10020000 {
 			interrupt-controller;
 			#interrupt-cells = <3>;
 			interrupt-parent = <&gic>;
-			clock-names = "clkout8";
 			clocks = <&cmu CLK_FIN_PLL>;
+			clock-names = "clkout8";
 			#clock-cells = <1>;
 
 			mipi_phy: mipi-phy {
@@ -492,12 +492,12 @@ tmu: tmu@100c0000 {
 
 		gic: interrupt-controller@10481000 {
 			compatible = "arm,cortex-a15-gic";
-			#interrupt-cells = <3>;
-			interrupt-controller;
 			reg = <0x10481000 0x1000>,
 			      <0x10482000 0x2000>,
 			      <0x10484000 0x2000>,
 			      <0x10486000 0x2000>;
+			#interrupt-cells = <3>;
+			interrupt-controller;
 			interrupts = <GIC_PPI 9
 				      (GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_HIGH)>;
 		};
@@ -554,8 +554,8 @@ sysmmu_jpeg: sysmmu@11a60000 {
 			compatible = "samsung,exynos-sysmmu";
 			reg = <0x11a60000 0x1000>;
 			interrupts = <GIC_SPI 156 IRQ_TYPE_LEVEL_HIGH>;
-			clock-names = "sysmmu", "master";
 			clocks = <&cmu CLK_SMMUJPEG>, <&cmu CLK_JPEG>;
+			clock-names = "sysmmu", "master";
 			power-domains = <&pd_cam>;
 			#iommu-cells = <0>;
 		};
@@ -563,10 +563,10 @@ sysmmu_jpeg: sysmmu@11a60000 {
 		fimd: fimd@11c00000 {
 			compatible = "samsung,exynos3250-fimd";
 			reg = <0x11c00000 0x30000>;
-			interrupt-names = "fifo", "vsync", "lcd_sys";
 			interrupts = <GIC_SPI 84 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 85 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 86 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "fifo", "vsync", "lcd_sys";
 			clocks = <&cmu CLK_SCLK_FIMD0>, <&cmu CLK_FIMD0>;
 			clock-names = "sclk_fimd", "fimd";
 			power-domains = <&pd_lcd0>;
@@ -580,7 +580,6 @@ dsi_0: dsi@11c80000 {
 			compatible = "samsung,exynos3250-mipi-dsi";
 			reg = <0x11c80000 0x10000>;
 			interrupts = <GIC_SPI 83 IRQ_TYPE_LEVEL_HIGH>;
-			samsung,phy-type = <0>;
 			power-domains = <&pd_lcd0>;
 			phys = <&mipi_phy 1>;
 			phy-names = "dsim";
@@ -588,6 +587,7 @@ dsi_0: dsi@11c80000 {
 			clock-names = "bus_clk", "pll_clk";
 			#address-cells = <1>;
 			#size-cells = <0>;
+			samsung,phy-type = <0>;
 
 			status = "disabled";
 		};
@@ -596,8 +596,8 @@ sysmmu_fimd0: sysmmu@11e20000 {
 			compatible = "samsung,exynos-sysmmu";
 			reg = <0x11e20000 0x1000>;
 			interrupts = <GIC_SPI 80 IRQ_TYPE_LEVEL_HIGH>;
-			clock-names = "sysmmu", "master";
 			clocks = <&cmu CLK_SMMUFIMD0>, <&cmu CLK_FIMD0>;
+			clock-names = "sysmmu", "master";
 			power-domains = <&pd_lcd0>;
 			#iommu-cells = <0>;
 		};
@@ -656,10 +656,10 @@ mshc_2: mmc@12530000 {
 		exynos_usbphy: usb-phy@125b0000 {
 			compatible = "samsung,exynos3250-usb2-phy";
 			reg = <0x125b0000 0x100>;
-			samsung,pmureg-phandle = <&pmu_system_controller>;
 			clocks = <&cmu CLK_USBOTG>, <&cmu CLK_SCLK_UPLL>;
 			clock-names = "phy", "ref";
 			#phy-cells = <1>;
+			samsung,pmureg-phandle = <&pmu_system_controller>;
 
 			status = "disabled";
 		};
@@ -686,8 +686,8 @@ adc: adc@126c0000 {
 			compatible = "samsung,exynos3250-adc";
 			reg = <0x126c0000 0x100>;
 			interrupts = <GIC_SPI 137 IRQ_TYPE_LEVEL_HIGH>;
-			clock-names = "adc", "sclk";
 			clocks = <&cmu CLK_TSADC>, <&cmu CLK_SCLK_TSADC>;
+			clock-names = "adc", "sclk";
 			#io-channel-cells = <1>;
 			samsung,syscon-phandle = <&pmu_system_controller>;
 
@@ -732,8 +732,8 @@ mfc: codec@13400000 {
 			compatible = "samsung,exynos3250-mfc", "samsung,mfc-v7";
 			reg = <0x13400000 0x10000>;
 			interrupts = <GIC_SPI 102 IRQ_TYPE_LEVEL_HIGH>;
-			clock-names = "mfc", "sclk_mfc";
 			clocks = <&cmu CLK_MFC>, <&cmu CLK_SCLK_MFC>;
+			clock-names = "mfc", "sclk_mfc";
 			power-domains = <&pd_mfc>;
 			iommus = <&sysmmu_mfc>;
 		};
@@ -742,8 +742,8 @@ sysmmu_mfc: sysmmu@13620000 {
 			compatible = "samsung,exynos-sysmmu";
 			reg = <0x13620000 0x1000>;
 			interrupts = <GIC_SPI 96 IRQ_TYPE_LEVEL_HIGH>;
-			clock-names = "sysmmu", "master";
 			clocks = <&cmu CLK_SMMUMFC_L>, <&cmu CLK_MFC>;
+			clock-names = "sysmmu", "master";
 			power-domains = <&pd_mfc>;
 			#iommu-cells = <0>;
 		};
@@ -754,8 +754,8 @@ serial_0: serial@13800000 {
 			interrupts = <GIC_SPI 109 IRQ_TYPE_LEVEL_HIGH>;
 			clocks = <&cmu CLK_UART0>, <&cmu CLK_SCLK_UART0>;
 			clock-names = "uart", "clk_uart_baud0";
-			pinctrl-names = "default";
 			pinctrl-0 = <&uart0_data &uart0_fctl>;
+			pinctrl-names = "default";
 
 			status = "disabled";
 		};
@@ -766,8 +766,8 @@ serial_1: serial@13810000 {
 			interrupts = <GIC_SPI 110 IRQ_TYPE_LEVEL_HIGH>;
 			clocks = <&cmu CLK_UART1>, <&cmu CLK_SCLK_UART1>;
 			clock-names = "uart", "clk_uart_baud0";
-			pinctrl-names = "default";
 			pinctrl-0 = <&uart1_data>;
+			pinctrl-names = "default";
 
 			status = "disabled";
 		};
@@ -778,120 +778,120 @@ serial_2: serial@13820000 {
 			interrupts = <GIC_SPI 111 IRQ_TYPE_LEVEL_HIGH>;
 			clocks = <&cmu CLK_UART2>, <&cmu CLK_SCLK_UART2>;
 			clock-names = "uart", "clk_uart_baud0";
-			pinctrl-names = "default";
 			pinctrl-0 = <&uart2_data>;
+			pinctrl-names = "default";
 
 			status = "disabled";
 		};
 
 		i2c_0: i2c@13860000 {
-			#address-cells = <1>;
-			#size-cells = <0>;
 			compatible = "samsung,s3c2440-i2c";
 			reg = <0x13860000 0x100>;
+			#address-cells = <1>;
+			#size-cells = <0>;
 			interrupts = <GIC_SPI 113 IRQ_TYPE_LEVEL_HIGH>;
 			clocks = <&cmu CLK_I2C0>;
 			clock-names = "i2c";
-			pinctrl-names = "default";
 			pinctrl-0 = <&i2c0_bus>;
+			pinctrl-names = "default";
 
 			status = "disabled";
 		};
 
 		i2c_1: i2c@13870000 {
-			#address-cells = <1>;
-			#size-cells = <0>;
 			compatible = "samsung,s3c2440-i2c";
 			reg = <0x13870000 0x100>;
+			#address-cells = <1>;
+			#size-cells = <0>;
 			interrupts = <GIC_SPI 114 IRQ_TYPE_LEVEL_HIGH>;
 			clocks = <&cmu CLK_I2C1>;
 			clock-names = "i2c";
-			pinctrl-names = "default";
 			pinctrl-0 = <&i2c1_bus>;
+			pinctrl-names = "default";
 
 			status = "disabled";
 		};
 
 		i2c_2: i2c@13880000 {
-			#address-cells = <1>;
-			#size-cells = <0>;
 			compatible = "samsung,s3c2440-i2c";
 			reg = <0x13880000 0x100>;
+			#address-cells = <1>;
+			#size-cells = <0>;
 			interrupts = <GIC_SPI 115 IRQ_TYPE_LEVEL_HIGH>;
 			clocks = <&cmu CLK_I2C2>;
 			clock-names = "i2c";
-			pinctrl-names = "default";
 			pinctrl-0 = <&i2c2_bus>;
+			pinctrl-names = "default";
 
 			status = "disabled";
 		};
 
 		i2c_3: i2c@13890000 {
-			#address-cells = <1>;
-			#size-cells = <0>;
 			compatible = "samsung,s3c2440-i2c";
 			reg = <0x13890000 0x100>;
+			#address-cells = <1>;
+			#size-cells = <0>;
 			interrupts = <GIC_SPI 116 IRQ_TYPE_LEVEL_HIGH>;
 			clocks = <&cmu CLK_I2C3>;
 			clock-names = "i2c";
-			pinctrl-names = "default";
 			pinctrl-0 = <&i2c3_bus>;
+			pinctrl-names = "default";
 
 			status = "disabled";
 		};
 
 		i2c_4: i2c@138a0000 {
-			#address-cells = <1>;
-			#size-cells = <0>;
 			compatible = "samsung,s3c2440-i2c";
 			reg = <0x138a0000 0x100>;
+			#address-cells = <1>;
+			#size-cells = <0>;
 			interrupts = <GIC_SPI 117 IRQ_TYPE_LEVEL_HIGH>;
 			clocks = <&cmu CLK_I2C4>;
 			clock-names = "i2c";
-			pinctrl-names = "default";
 			pinctrl-0 = <&i2c4_bus>;
+			pinctrl-names = "default";
 
 			status = "disabled";
 		};
 
 		i2c_5: i2c@138b0000 {
-			#address-cells = <1>;
-			#size-cells = <0>;
 			compatible = "samsung,s3c2440-i2c";
 			reg = <0x138b0000 0x100>;
+			#address-cells = <1>;
+			#size-cells = <0>;
 			interrupts = <GIC_SPI 118 IRQ_TYPE_LEVEL_HIGH>;
 			clocks = <&cmu CLK_I2C5>;
 			clock-names = "i2c";
-			pinctrl-names = "default";
 			pinctrl-0 = <&i2c5_bus>;
+			pinctrl-names = "default";
 
 			status = "disabled";
 		};
 
 		i2c_6: i2c@138c0000 {
-			#address-cells = <1>;
-			#size-cells = <0>;
 			compatible = "samsung,s3c2440-i2c";
 			reg = <0x138c0000 0x100>;
+			#address-cells = <1>;
+			#size-cells = <0>;
 			interrupts = <GIC_SPI 119 IRQ_TYPE_LEVEL_HIGH>;
 			clocks = <&cmu CLK_I2C6>;
 			clock-names = "i2c";
-			pinctrl-names = "default";
 			pinctrl-0 = <&i2c6_bus>;
+			pinctrl-names = "default";
 
 			status = "disabled";
 		};
 
 		i2c_7: i2c@138d0000 {
-			#address-cells = <1>;
-			#size-cells = <0>;
 			compatible = "samsung,s3c2440-i2c";
 			reg = <0x138d0000 0x100>;
+			#address-cells = <1>;
+			#size-cells = <0>;
 			interrupts = <GIC_SPI 120 IRQ_TYPE_LEVEL_HIGH>;
 			clocks = <&cmu CLK_I2C7>;
 			clock-names = "i2c";
-			pinctrl-names = "default";
 			pinctrl-0 = <&i2c7_bus>;
+			pinctrl-names = "default";
 
 			status = "disabled";
 		};
@@ -906,10 +906,10 @@ spi_0: spi@13920000 {
 			#size-cells = <0>;
 			clocks = <&cmu CLK_SPI0>, <&cmu CLK_SCLK_SPI0>;
 			clock-names = "spi", "spi_busclk0";
-			samsung,spi-src-clk = <0>;
-			pinctrl-names = "default";
 			pinctrl-0 = <&spi0_bus>;
+			pinctrl-names = "default";
 			fifo-depth = <256>;
+			samsung,spi-src-clk = <0>;
 
 			status = "disabled";
 		};
@@ -924,10 +924,10 @@ spi_1: spi@13930000 {
 			#size-cells = <0>;
 			clocks = <&cmu CLK_SPI1>, <&cmu CLK_SCLK_SPI1>;
 			clock-names = "spi", "spi_busclk0";
-			samsung,spi-src-clk = <0>;
-			pinctrl-names = "default";
 			pinctrl-0 = <&spi1_bus>;
+			pinctrl-names = "default";
 			fifo-depth = <64>;
+			samsung,spi-src-clk = <0>;
 
 			status = "disabled";
 		};

-- 
2.43.0

