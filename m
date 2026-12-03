Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796331999;
	b=NuDL1nyVcSB9mZCC2XEbkTdSPsgU70l8Vw+VHUszSdU8nQy7Uxq8nqVd/ZAkaJ28qFHJ
	 KcKMpAn26P9NVehMgH9/thifVF97Yr75ma28uUWhqQmYfC/D4Ti6g51XmkhIsceAX0TBW
	 80mvbnr9BLHqglQS/jCM9i8AZxIxJvsQludrC3FYrlvFkc+qjqdCXB1NgKvaW1eaa1sXu
	 wfuyL1mkYlVmQKRfjtyPFj3kpoB9hr5MqOPH7VXqZPooljOZ0va3eWLOHSiCCbAaD340J
	 8gmhmZdeZW8p00QuPG38s2k4Q+Twn2FOQHb3EethyqBiWh6sBuPIW+DqpFmMoCSO8ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331999;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-exchange-messagesentrepresentingtype:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=4JFxeT/LcnE/WDoPQHCmvbMhd4wlz+Fu1nI1EMs3Ki4=;
	b=H+K7qo/IP/reltBCObftD41YxDh2SQixfGC1lTbZAaZa42jBqnRP6PaQuQoDxBF/iE7U
	 +AD9TlMOBxiqEuR/jC9ttpaTJF5u7tiP6VTG+ktsolserZry9zorVQ2q/F3DvyBMfeRMn
	 kzetZlKqA/Y2n1yyFUd7pW0cANW3dHFv8pcYduzyJ0N5t+Pg3nzHsA1dHyPoWZiyziObk
	 4eeFfnfdTWIzjFJUep29uJtf70hxudLYlJ2NgnW3cFQOjBcvMmCZ+oMcODUquVVc7WF2K
	 kY03lPVYkvCnquI4lFw1u+u9Lky7izP0o9qRNnlE1xkG3jOR1PtmZm7oTMwSofAUCMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=kTyZfqbu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.10
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazolkn19013010.outbound.protection.outlook.com [52.103.33.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDBF6606A333
	for <ceph-devel@vger.kernel.org>; Thu,  3 Dec 2026 21:06:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDBF6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=kTyZfqbu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S0PbB5zAwmNaHcUoX3ZOBB9pyWOQx2VUdwcy0FVhfcxcomCBBuesZYfLLOP5noDhLRjm2Xj3eONbiEuEuh1b6eyH13KpbN44Oe0cyprwRQpNvnCmNEoGKinHQrtGucjHHYTvWFZ7uuzYMcEqOXB5c7LvpLPwA//8fFHJDamB+03dVnnwx3z4YiD+f1YjwRuK5hpmNs6+otNNdO6BL/7qVJ5g+IgrwgGc+QaXuqXTh9GqOorJ95hUXkF7V1C8rZvjr1rDB4Z9fNuud25raBeI2tYcuSHEhRzN5DzMGrWvLe1+oUM2hU7KB/P/BP/p80zTAm0F5KGeJS4ObNT+CyXeLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4JFxeT/LcnE/WDoPQHCmvbMhd4wlz+Fu1nI1EMs3Ki4=;
 b=nAD3P+RTlinOcz1fmxil+g+NuLv7MVyTK2AYvTT7RDdaQyIDnRTvQAb6Cdt7G2K7pCi65WAzeARHv9NULWsPXFJNIYSmBuftU1bFqxuGsYK+af0+c7jtpvMOLZvSS2+me6A+eabdMRChQo7Xe6zXoog3eTiRkX0opKM1ywPn6Ohp80vmh5NJx/oPDVGs+63Qw4Tc2w6yhj0ABRWVRFx8CeVGw4bmat36yF8zpnqG4G4V0lyfGxPuR1dCkqQVhQ6ENVaxRDvXZdnL3OVJIJb9Lr7BXsdoNGRJ/vZGkd14+QebCTZJ/MU/Ze68YywPXagY7/BLjpxcSZ7PQmC05cwyxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4JFxeT/LcnE/WDoPQHCmvbMhd4wlz+Fu1nI1EMs3Ki4=;
 b=kTyZfqbuk+eGN7IrGspT0R1ofoI87lpD6cXxdmbmqOvwZ3Lo/A6QrSWtjAi4rDNuW+FnRpeFTEfbCM3A/1eu4nahTA93MvOgCZs/U1OHHHoK/iIEyvfO+YC3lRUEEnnpiBLh57baRdVjgy7F+GFGsrTJQbXJ7qqxVMuHgG0oBkq2zqv4aNAW84yXJj1gsauw0ppqhG2abJD/jRrN8oZ3zP/pwe+LuqS2wAMcot10kcDykEBbe/rwk6dMuPEgt8fvtWGVBU1Brzaq+xqmoAOEWSE7vc6OkCMm9BLNMJEms5QEc78CMDYFsVy/VQ1l+fev4rJ1SAvnCaqw2UEHz6dNeA==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by VI0P194MB2373.EURP194.PROD.OUTLOOK.COM (2603:10a6:800:252::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 21:06:35 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 21:06:35 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: Raphael Zimmer <raphael.zimmer@tu-ilmenau.de>
CC: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>, "ceph-devel@vger.kernel.org"
	<ceph-devel@vger.kernel.org>
Subject: Re: [PATCH v5] libceph: Fix out-of-bounds writes with oversized
 monitor reply messages
Thread-Topic: [PATCH v5] libceph: Fix out-of-bounds writes with oversized
 monitor reply messages
Thread-Index: AQHdg2ouAHLsOxXbxEm/uKSLX701Jw==
Date: Thu, 3 Dec 2026 21:06:35 +0000
Message-ID: <179633199495.40643.2439590117709099367@jamessawyer.co.uk>
References: <20260605081000.647658-1-raphael.zimmer@tu-ilmenau.de>
In-Reply-To: <20260605081000.647658-1-raphael.zimmer@tu-ilmenau.de>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|VI0P194MB2373:EE_
x-ms-office365-filtering-correlation-id: bf6155c6-4a4a-4edf-98a6-08df518150c5
x-ms-exchange-slblob-mailprops:
 znQPCv1HvwUXBahuwteIkQeW30lJPuxOjfH9ZBgytbZ2ZDKmD3WWmRhliQav1wbn1HXzEHPsCFEdXRlKMvaMcZf5G52qp/Ib5LMWV2o8fbKK0CR8eClU8kcTZpBA/YnMHSJq7eEYo0vRVuiAgna2XoTex9T82DGND5wOVcvr4IXmnwJduLzX1xmjqQowGceo7S584UdHjtB6Bq33BQZntdaxTtd+/vIZy1lv9TZvsycQFYsDH04obfyDRQOOpf5zXgK0641dfgKjAqS4Lg6+SPDnaXphBzTzxsTMo3PvNWC3Kc9ZDnJuhXobXuXnp3XoawO/o/n8Rn5z/l6mSKpy4OOAE1FMnFdz+lwby9/E416s82JiyuKlNOSQl1lkpjVzBol3AfHu9Y3QtvFXvV8K3w6VxwZx3NkdjvWeRmmIIYAGfpV6rI82ZvigUPoTr+M0w7Usjp50G70gScspbeAAIGegmrk/BZDh46j4E4QS1UJtNI7ban+SFxdK8KaEUhESTzN+f/EjWYlcLfFOyDeWaU4J+hI0GnNk1eRz8tf1m8KRRnR1RuCMF1z/Oz3pT2OLshRTnGogxJGTc0RGvTgOCLnJVLyLTXSkEIxog3FHM/mlmvTS+yZTRuZU9Urol57K44lss2umv+vmZc5jxOEvmGKwME5NVNK5pYmEcoK/WzfQeq4LeRC91TyztRp7kp4Id/2tVHKRJqfYJhaDCfsmlnat5CCXvUD+XmKyFshGSfYGB6in7aiiuw5qenr8GLrBN6l3Pjlk8mk=
x-microsoft-antispam:
 BCL:0;ARA:14566002|4140399003|25010399006|39105399006|55001999006|24021099003|20031999006|24071999003|31061999003|8060799015|38102599003|8062599012|19110799012|24121999003|37011999003|25031999004|12121999013|15080799012|22091999003|40105399003|25131999003|102099032|3412199025|440099028;
x-microsoft-antispam-message-info:
 =?utf-8?B?YU1xZ2U2S290dXhMaTVMTVJ5NnZ5WVlENW1XbWw5NzFJM3Jqbm5Kano1RnVz?=
 =?utf-8?B?ckw4NzlhR2V6eDJsYkQ3ZS9meEVtNXlQNmdCMzFNRG14ei9ydjFrckZGdEZi?=
 =?utf-8?B?MTlvbjJJZDVGSk5zWmZaRDB1UHZLQTdzRFhVN3NXM1ladHhDNm5wQ1NVUkE2?=
 =?utf-8?B?eWtubEJubjZmb3N5Q1o0aVB4RCs3TUNCQ2MwQ3gwRkV6QVJFaitZb2xjcFRl?=
 =?utf-8?B?MFpDYkhpMGxiZ0h0TS91UnQ3dUJSNFljaFIxOWhXVURZeS9UNG5mNHlyS1Rn?=
 =?utf-8?B?Z3VNVXhDblhobmxFZHlEMkdDVlN1d3hVUzZSZzE4b3hDeTBkaUplUTZUMkkv?=
 =?utf-8?B?K1NnbUFYZ0wvUzNMSUMvNHNEeVZRd016MVoyV1E1SVYxWmFsVGdKcld4bWFa?=
 =?utf-8?B?WmFxU0tiUW8wdW1QVFdqZXh2V3VoMFh4SXBNYTBKZFo2OEQzZnJlVHlBNlQx?=
 =?utf-8?B?Mmd3V1YwQVNJL0lLMFV0OXc1V0Zpc3BKSC9ta0JDZ3ZUdWFYakV1RmI2UVBa?=
 =?utf-8?B?NE9DSzRMUjdUMnV0Z0plMWpkVkRBcnN2cXMrYnB4c0lvNDZlOFdJSkhhMDhL?=
 =?utf-8?B?OWtsdFZ5eFhiMnJFQnVBblZpTit5bVpKVmw3Q2hxdnY1eVhVYmRmYXRhYVJL?=
 =?utf-8?B?UXVmdEJNMk15bXZTd0x3ZncxOWUzQXU4Sm5RMHA4akZVWm5wVUU2TDliSTJW?=
 =?utf-8?B?L0NsbFJLeGZnNEdDR05LMTE4b0NhSGxJeHQrTHgrZkRQeFNKZU85em1mekxl?=
 =?utf-8?B?U2labmJCcW5TRXdjYUdPalZPMDdBdU84VEVldU5UeEVINGFNVE4ybkNLUkVa?=
 =?utf-8?B?U0lKc1ptTm92N01ibklra2tLMmhqWXZ2eVdUejhtcys4dTZaYkN2cGpxWE9U?=
 =?utf-8?B?VlVFa1h0dVZLMjVNeGM0bDl6S2lFbVptUXMxUCtVaW9aa0RIRUZrR2hOSHlO?=
 =?utf-8?B?ZjhoSy9QdTdaSXVoem8wSkkyWERyaFBIaEZwSEo3Mkd3dEQ3V1hha2lpa3F3?=
 =?utf-8?B?cFg4SVdGNnRwWWl0dDFWKzZ0eHVobEE0VDdCbmk3WGdCaXRTQkFMN0Z5d2dQ?=
 =?utf-8?B?VENTQWZBN3dmNGxNb2hLSVA0WkplMUU5VFd3Z05OVW1QQWIvSDU0Rm5qWXNW?=
 =?utf-8?B?T0hLSzEvM3lWNks5RzUxOG9mWUxLOHNhc0V2OE85ZGduYTQ5bmlNOWg3MnRa?=
 =?utf-8?B?VXlicmorY0JuaGs1aUFLVFlsK0FxRTlCNHFFb3ltMmFJZXdrRGxTKzhNdm5N?=
 =?utf-8?B?SFlyaUUrdkN5aERjMFRvc2tDNWhxMm02YzlubHZTaGNLOHFmNi9YN3JJT1VG?=
 =?utf-8?B?SllwRThBbWhScnBzVXlzQTliSUlQMzlETWoyQWx5RU1SRU8xU0hrdEtrOTI1?=
 =?utf-8?B?QTA0ZjlOeXR6cXFVTHlZWTZPeW13Y3NNWVBKWDFtbTNDM2Q1YzhHN0srbEY5?=
 =?utf-8?B?UXFqS25RbVRYdTlrZDlBRHVpSUlsVmdobll2QnVTRWY2d2pqZzZPL2k3cmRu?=
 =?utf-8?B?NUY1QnQvcHRqY0QzV0pmMGJlOVIrandodXdGb0lwTVFKWVFnd2Fzb1YvdEMz?=
 =?utf-8?B?YTVsYkFoVC9tTXVEeDRnV3liNlp1by9aa2VJS2c4WFNkVXY2TWRsY0QrVTdY?=
 =?utf-8?B?OWhiRlprWndpSnhRSTZqZHpQQ0dzY21CUXMxTER2R1JzNEI2cUZHOEQ2bGM4?=
 =?utf-8?Q?IJIHdX6Oqm+PlOCeI5rC?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?dTZiYmIrRzNYWktVSGRadWpLL1ZqU1BsdW0reS81eGpUR2JkK1p0bmozclVk?=
 =?utf-8?B?c3FTRS9UU3pGa2U2OGVUTmV0OCt4RlphNHRZTy9FTTZmR2FrUGlsdUdudmt2?=
 =?utf-8?B?OTBLMTVMa0x1dnNodDFZSmF4Uy9LMXNUc0tCYVMyK3B4ZWcydG00ZFM1b2k1?=
 =?utf-8?B?cE04czVBZWZOTURNRkZXSGxGSXc0RWdKcVVDaDVNeG9BQjQ0dUhqWjJTSGhz?=
 =?utf-8?B?a0w2T0tJK0dJdTdvUTdGeDl4YXlhbU5MMmpmSVdXRk03ZHo2L0REdnE1cFJv?=
 =?utf-8?B?bDU2cUpWVWV2cnBwTERVNEM4SEhDMmd4YmN6TnVCMnBab0ZjTFMycGl4eDFQ?=
 =?utf-8?B?Q0lnVi9hckhKWmt2NmVmRHR0UkJGSHFTanpReHdVZkp6Y2RBY2FJL0pvZlZu?=
 =?utf-8?B?cllSMzBhQlVDbnU2bXdPc2poOEZRdHppUkN1UVpiQUtqZWxDYXNJZ0VnTDVE?=
 =?utf-8?B?bENoV2ZlYzM1UWRkc3dCZGJReUxhdUplSUR3TEdwRFc2UDYydGhET2tTejdS?=
 =?utf-8?B?ejRXQWQrU3lWeURKMDlHaENmNTF1NENwRGRnM0NjY2xHdmJkTU1SRWFZeisz?=
 =?utf-8?B?c1VZcmMzVU9QYVBCcGpsZTduK0JZSlFtaW9PU1A1K1YvWkJwczM0UGFYQlpj?=
 =?utf-8?B?ZmtwQ3NjWEQ0MG1GRFNCdCs3SEhqNmlmRFgxcnBWVGVPb2tpNVZLdEpjbVR3?=
 =?utf-8?B?Uk1FNm9yUmU0eDBVeXRCN29YSE1ucEYyeUsrT0VIL0wxbTgvckFaekRBTWEr?=
 =?utf-8?B?TzQzV1FveXR6MlhPdW9vQ2NxL2NNOVk4MkJwTUtyTkF1UEJuTEdjU2N0VWUr?=
 =?utf-8?B?QmFNd3B3MkhBSzZzQVdsSEFKYndIZDM3VmZnUFR6cElBU1pRNVF2R1orWVd0?=
 =?utf-8?B?T2VPQXFVdFR6VnZhY1cvNnlIKzZrVmptV2s4QmN3OWVlelN4aGkrMzVrK2ZO?=
 =?utf-8?B?VTkyNk1mUFYxaUFZc3MzYmxQcUFDWEVnLzlMYitSYTVoNTA2cmtmWDBxUkZC?=
 =?utf-8?B?QkVSSlNFWTk3NitxMzV2R0JmdlFXc3ppcjAyMEg0SWFWa2tGMm52Yml1Q2s3?=
 =?utf-8?B?TlFUc0dnSjhSaUFoNC80TkNBY05BcXc4bTdVcGNJK3hoam1NSTNpL0xHL0Rm?=
 =?utf-8?B?TEljRE9xUGYxN1JGZm9xNlZITmFLcWh3akNGSHY2VUtZVCtDbHFUamF5QzZh?=
 =?utf-8?B?WXg4WnZ2b1pScHIyWFlxdDBpYWU4L1JOMFh0N2h3eW1kSkU4STFVY0g3bENZ?=
 =?utf-8?B?V0lBbVhnSWFhTHdhdGc0cFFFQ2JUTk5QZ3F3Tkhob1B4OUNiVE10S1g3ekdN?=
 =?utf-8?B?RGFVM0dSZEVid1dWT2cvQ3lpaXZQSVAvK3N0Qmh3UlQ3REc0LzJNQ3ZxUEVZ?=
 =?utf-8?B?bStPYUF5T0dpR3AvYUVwalJZRElDaFpnZHNnWitCTzdPSWVNemppNWM5SVJs?=
 =?utf-8?B?TVhhTU05cGMxQ212S1VmdExEcHBoY1phZG5UYmk4cFc3SjByMGRrRzFYYzVr?=
 =?utf-8?B?L0xHbGIzNFNvbkllTDdwenFseSt0WUloK2lKamttcDNna1kxSHlaNGxJNjJH?=
 =?utf-8?B?QitQQ2twblFqTWdFVmdJMFpnWFFmcktITGFzZXZBNS9qMzZnOVF2ajJmRXJR?=
 =?utf-8?B?RlhjeUJIMm55OWt5cEpSVERWcXdWcEZ3akYrTXlnakQvL3lKN2ZFbjlJSlFP?=
 =?utf-8?B?bVVjd0ltNU1ZSW5DSzVYK0tlaklja1Zwck1CbkhWY01Ic2FqRDhyMVlDWUEy?=
 =?utf-8?B?Nk1wMXlwbVVpdGVybHRaVDFlV2RIRWoxOHBxNmluU2FucmJ0WUJqbkFoMzNN?=
 =?utf-8?B?V1kyY3ZVVFVoVlVoeDFGZzNiU2pRV0VvS1dMMjFjNmdGWnQ4dkZyZHhGQzdp?=
 =?utf-8?Q?mx0R/xD9pJkTo?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <B76EB111BF57104CB31B008ECA1D58F4@EURP194.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: bf6155c6-4a4a-4edf-98a6-08df518150c5
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 21:06:35.4436
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0P194MB2373

SGkgUmFwaGFlbCwgSWx5YSwNCg0KSSBoaXQgdGhlIHNhbWUgYnVnIGluZGVwZW5kZW50bHkgYW5k
IHJlcHJvZHVjZWQgaXQgb24gYSBzdG9jayBVYnVudHUgNy4wDQprZXJuZWwgKDcuMC4wLTQzKSB3
aXRoIGEgZmFrZSBtb25pdG9yLiBTb21lIGRhdGEgcG9pbnRzIHRoYXQgbWF5IGhlbHAgdGhpcw0K
Z2V0IGFwcGxpZWQ6DQoNCi0gVGhlIHRyaWdnZXIgbmVlZHMgbm8gT1NEcy4gQW4gcmJkIG1hcCwg
dGhlbiBhbiBvc2RtYXAgdGhhdCBkcm9wcyB0aGUNCiAgcG9vbCwgbWFrZXMgdGhlIGNsaWVudCBz
ZW5kIE1PTl9HRVRfVkVSU0lPTiB3aXRoIGEgbm9uLXplcm8gdGlkDQogIChzZW5kX21hcF9jaGVj
aygpKSwgYW5kIHRoZSByZXBseSBpcyByZWNlaXZlZCBpbnRvIHRoZSAzMi1ieXRlDQogIHByZWFs
bG9jYXRlZCBmcm9udC4NCi0gbXNncjEgKG5vIG1zX21vZGU9LCB0aGUgZGVmYXVsdCkgb3ZlcmZs
b3dzIHNpbGVudGx5LiBUaGVyZSBpcyBubyBXQVJOLA0KICBhbmQgdGhlIGZvb3RlciBDUkMgcGFz
c2VzIGJlY2F1c2UgdGhlIHNlbmRlciBjb21wdXRlcyBpdC4NCi0gbXNncjIgY3JjOiBXQVJOSU5H
IGF0IG1lc3Nlbmdlcl92Mi5jIF9faGFuZGxlX2NvbnRyb2wsIHRoZW4gd2l0aCBhIDEgTUINCiAg
ZnJvbnQgYW4gT29wcyAod3JpdGUpIGluIG1lbWNweV9vcmlnIDwtIHRjcF9yZWN2bXNnIDwtIGRv
X3JlY3Ztc2cNCiAgW2xpYmNlcGhdLCBmb2xsb3dlZCBieSBhIGdlbmVyYWwgcHJvdGVjdGlvbiBm
YXVsdCBvbiAweDU2NTY1NjU2NTY1NjU2YTINCiAgKHRoZSBwYXlsb2FkIGJ5dGVzKSBpbiBfX21l
bWNnX3NsYWJfcG9zdF9hbGxvY19ob29rIGluIGFuIHVucmVsYXRlZCB0YXNrLg0KDQpBbiBlcXVp
dmFsZW50IGNoYW5nZSAocmVhbGxvY2F0ZSBpbiBnZXRfZ2VuZXJpY19yZXBseSgpLCBhcyBnZXRf
cmVwbHkoKSBpbg0Kb3NkX2NsaWVudCBkb2VzKSBtYWtlcyB0aGUgMSBNQiByZXBseSBoYXJtbGVz
cyBvdmVyIGJvdGggbXNncjEgYW5kIG1zZ3IyIGluDQpteSB0ZXN0cy4NCg0KSXMgdGhlcmUgYW55
dGhpbmcgYmxvY2tpbmcgdjU/IEl0IGRvZXNuJ3Qgc2VlbSB0byBiZSBpbiBtYWlubGluZSB5ZXQu
DQoNCkRpc2Nsb3N1cmU6IHRoaXMgd2FzIGZvdW5kIGFuZCB0ZXN0ZWQgd2l0aCBhbiBBSSBhc3Np
c3RhbnQgKENsYXVkZSksDQpmb2xsb3dpbmcgRG9jdW1lbnRhdGlvbi9wcm9jZXNzL2NvZGluZy1h
c3Npc3RhbnRzLnJzdC4gVGhlIHRlc3QgaGFybmVzc2VzDQphbmQgbWVhc3VyZW1lbnRzIGFyZSBm
cm9tIHJ1bnMgb24gbXkgb3duIGxhYiBtYWNoaW5lcywgd2hpY2ggSSBjaGVja2VkLg0KDQpKYW1l
cyBTYXd5ZXINCg==
