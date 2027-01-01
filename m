Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798799337;
	b=iY94b1TYgh4KqummZ5bXDboJSPtS0mvQzz62ZVM0RDYTzucO/z2JyJS1iAHih0fobSWL
	 og+tF7PBxx6KJH6B/O/kZL8qHQFn7stqb0o9zJQADKy9bKscKNYOcDwes4Z3a+GR+rsxG
	 nAyx/ddHcEx6sClPkPbKf1nXAhQRyU5qSJ1fJblxi2jaq+eLpkWSrOaggebjQx9rfro+0
	 KTszMk+bYRRE5mOzZCn2Yt+ZIdNuU+TW9A+y0/yJccG0uX9kIe8Ot7U3UDQW+tnLoCo44
	 RanlMbRPMHEpn+eQEdhPgAgiTxadp53TC6V7ESzNRwNMroLytyfSwaYmTEBRAsimMgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798799337;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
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
	bh=uYDQrcQCWfWZWM/tTLuqQp4D2wk+lbgKWAotJ/rbrHg=;
	b=35ocpWdMTZyMz5Qwb42AQfdQutPz97Gn11oh093dd/fher/I0cESc0Gv9pq1GUL+zkTh
	 QKd4BaCy70YN2vlQzyESckP6ESALRl/19sVvsfG7VYVMASMIxlogqMcsmH1hHUvHypYf1
	 U3kmyAIx/+JeMDjMYfO18oIzwkH5db4QzSzcHTqYY0F8N95F2xsGFdw6T3+4ljsArYVgw
	 0O+mt7SuboZ8mw0lm60Rt6bz27IJljD4wNVlCyKoh8HFWi988UraGYAdgwRwWs9S6uZnu
	 nLEGLw0XQPJg68aCSRj/W9G+6zd1HtFtEcjySNlBNAk1DGKDeyg+hxUqJSFUFq62Sjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=AnYwF5VA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.2
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazolkn19010002.outbound.protection.outlook.com [52.103.32.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A20D1606A31F
	for <ceph-devel@vger.kernel.org>; Fri,  1 Jan 2027 10:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A20D1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=AnYwF5VA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sF/WMQyyLV1h4bsgK/MdinJwh6SeELJMEvxnel94LcQNsZyIhdWrXu0+wfSRaHDYlpCesy2IwA7v+oVA0lYp011DEQqsievwuUb+uAdVvIBiSpBIgXwPNL7pVvwBT2VknGItqoo2BvtP0wYHdfbR+vAeEREHSatHACj96fh4PKL9S/A7c1CnoseQFyVg65Q6Q91mFffPbciyfAeeHtKTjeMpo+31ERez0h2bDKk8qHueeE1GWDHyPB6FTpLLMvjmZ+cJfG3vf4uvYQPVsA25qIwhhmQhXtci+bRjPR215SI4j9Hag0/GldlNJBf13i8jzptFD2awA+IljndvGobgOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uYDQrcQCWfWZWM/tTLuqQp4D2wk+lbgKWAotJ/rbrHg=;
 b=czczxXjQ0gYj//ypKPWa7njDYGQo85cqEQGUhWbzUzMg99KCOTzE3K0a89FnnMfFEKG9sTNhHXZWJmjOWN3THoernIlbNO7BLbHgFVyha4royZhMA4O4Sr+5U6tHwczkTwW15PID7m/NNi9snphdPHBnw1FA0C+KZru+nYo+pbfVOgyEOuxbSA6gV+m+pjYvRByrZ3Eoa8Iw5axsrI5Z+i95cX49huFFUAZPNtbyvcvgQzQihEfvKHlWkP1TVY32zec2DL3we8u4+t+AfAl6UN8HHbUcKEJOFxml+uevFt40M6FNEjnW5NsGbs1ohFPSIQ+rUPsbrZEr/BCvMyns6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uYDQrcQCWfWZWM/tTLuqQp4D2wk+lbgKWAotJ/rbrHg=;
 b=AnYwF5VASMsOFdKfOlnHERXzqerrNd0xkXtMyImFXhDZ1oEodlDeFsrU2p+pCmIqY4zo+obthKldEKGyMW8FSynz6TUlk7qMf5MeGRLhoFBHFm3pxHv3YKJwl2RahfFcc+iMuywVrD46V0zDkx3ua1AgajTYF6Qp38mO5d7/GXHSoEos0BSsgrkN9xmUO9LHmpfZgrmUK3mHx0mMlhDVfx7RKDCImj1GnVXhFv7SDX8bEtg1hFgc3zU2kCy99GVE/LbfN/x9eMyNnviIkrQqt3QZ4IUNOUY4YfiZvCq020FOVl3ccg54D/GTu5nEmaOZcJvluvZDJu0SaETSlf/qig==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by VI6PPFACEF7B636.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 1 Jan
 2027 10:28:52 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0779.010; Fri, 1 Jan 2027
 10:28:52 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: Xiubo Li <xiubo.li@clyso.com>, Alex Ainscow <aainscow@uk.ibm.com>
CC: "ceph-devel@vger.kernel.org" <ceph-devel@vger.kernel.org>
Subject: Re: [PATCH v2 8/8] libceph: don't reset the sparse read state on a
 keepalive timeout
Thread-Topic: [PATCH v2 8/8] libceph: don't reset the sparse read state on a
 keepalive timeout
Thread-Index: AQHdmdrlQjT9FKzNe0K5uGxU2bLZ9Q==
Date: Fri, 1 Jan 2027 10:28:52 +0000
Message-ID:
 <DU4P194MB297126FA8EC44C4724EFE25BA72EA@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References: <20261209-b4-libceph-revoke-fixes-v2-8-6708829b13db@uk.ibm.com>
In-Reply-To: <20261209-b4-libceph-revoke-fixes-v2-8-6708829b13db@uk.ibm.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|VI6PPFACEF7B636:EE_
x-ms-publictraffictype: Email
client-request-id: 4858f380-c54c-453c-bf61-50c52dfb5258
request-id: 8102da03-b488-41cf-6c93-08df67f20805
x-ms-office365-filtering-correlation-id: 8102da03-b488-41cf-6c93-08df67f20805
x-microsoft-antispam:
 BCL:0;ARA:14566002|15080799012|37011999003|24071999003|24121999003|22091999003|25031999004|39105399006|261223233016899003|21061999006|24021099003|55001999006|4140399003|20031999006|38102599003|31061999003|8060799015|8062599012|19110799012|25010399006|102099032|25131999003|3412199025|440099028|40105399003;
x-microsoft-antispam-message-info:
 =?utf-8?B?MUloek9YUEtDR1FKK0JFMmtOWkZSQ2RNVFlaaVZCbzl0MVpDai83ZFJiTWVv?=
 =?utf-8?B?N21mcVE0SUVmeTRaeXZKdHIvbXI0eXpVQXkyVy9IRE9PZWplOGtBOEd5NHhP?=
 =?utf-8?B?SVIvM0Y2U2o5bCtjS3BzQjJ5anAxeDUzd05QdjlndWFSeFg0NmVWQmRXNm00?=
 =?utf-8?B?NUNqQml1WkpqUnpQczk5NFFVK1A2dW91RVFZbktNSFdQNlZFRHBOck5HeXNj?=
 =?utf-8?B?dS9SMmpKSUgydHZWS1ROUDZ0eVIxNkhYblFHdFZMVzlSZUVvUFlvQUMvYTRv?=
 =?utf-8?B?OVlsdlhGVENGYkhudStGVHhnRU0ydUxqNzZhVGhvZnZ0UGxXZmhpVTEyd1B6?=
 =?utf-8?B?aTFqTjRldlYrV1lKRXFPZmhHRWZUY0M0WEtlNXo3WHVaSmc2WWt5c2pGeXBs?=
 =?utf-8?B?bGg1SVZvMmdTUHJwZzV5OVZVdXNMTjBXNWZLK25HMVZQeUpVaVMrYzNtRGNr?=
 =?utf-8?B?Q0pxRFFRL2k4NUh6YnBxdWVyZkZiUDhpQTVRWTUxaUFTcm81N1IweGZQdTE5?=
 =?utf-8?B?R1FYV2dUVDlxSzZvdmsrMXFid0w5MHBUa3B1WGc3YkszNXVwQXhLV29qdWly?=
 =?utf-8?B?V3l1VGlFZzlTK0FZS1pSOGlnZlhWeXJWUFM5b2k5TkZIbDlGVGpUK2RTWkl2?=
 =?utf-8?B?ei9SVVJWbGF5aWxNSXVLcGxDMFk5T29rVjBrTGlVTFJoSVJWV2hIVVhFaUI4?=
 =?utf-8?B?bm5iZ21Xcml4QkY5eUFaellSZjRRQk1sNk91UGQ2WHBsek5JR0ZqMS9TSWNQ?=
 =?utf-8?B?aEZJYWhkbWI2YTlhVitxUDk4QVBZVFFTTDd4aTdNNHlERUdVZlBHcU5RbzdC?=
 =?utf-8?B?UFVXSFVFa0RpcGN0OGIrazFzNTVnU0hTcUZxNkZDOWNPNUsyYmVaVGFOVnU3?=
 =?utf-8?B?MjVtYm1kYVJxSXJkdjgrakVudGxDZTBJYXRVUDVXanNoNWJRZ2Q1ZWlXR2py?=
 =?utf-8?B?M0ZoYTVvS0hNR1E1cm1PVW05RGd5Y2locUQvSTNCY3ZpQitzakV6UkhHRU1I?=
 =?utf-8?B?QUVsVlJJWlI4eElnWVBnRDd2ajdDaU9NY2RDcG9nMVlnZXNBb04xSVVuNXha?=
 =?utf-8?B?YTN0LzBLVzF5aERlZHdXcWpodW5hOUxRNjNnQmR2cng1TitpNDJoRFRwdXE4?=
 =?utf-8?B?UlIvT2ozam1vYU03YlB4MFdIbW5mRDQxdUMyM2hNekR4UC8wcmxCRkRBOHdT?=
 =?utf-8?B?N3N2czY2MWVlVnNoNHRwUDJNbDluYlVORUs0N0RubkpicW9SaUdOS0F2b25Z?=
 =?utf-8?B?L2QrZ1duYWdKcmp4WHc0ODJGenNZQ3dQMGZOdmh2YXc4VUFxR0dEQXlZN1Zo?=
 =?utf-8?B?SHV1MjNqMGhNV2lhNWN3S2FzYTlIQUd5MVNnY2UwOXBscktKVjRYckdobUhJ?=
 =?utf-8?B?V3M5bi9rSzU4cWhCUGh6Y3lTaWxFOUxaWktUZTJTeWdLdjdRMUM0SjVHVFZU?=
 =?utf-8?B?NnJxeFNOVmxha24rSzZzbkxSS1pPbi9pdzJMRU02b0xlQitwS0xHYjdBOTVX?=
 =?utf-8?B?R2gycExpa0wyVnNsd1kyenZQaG1GN1dBZis0OHdITmZJcTB2UWdHR0d3Z0Ew?=
 =?utf-8?B?K3UzQ1NSbVFDR1FPNDI1cUJtU2pxRlpLMHpoS2Y3SEtaSlJzZ1Z3ak15WW5w?=
 =?utf-8?B?U0JPWmZjMGhFM2xDWUJZWkU0bVQwSG5nUkk0cTdNQ0htR0Q4cXNnYmNqaXFx?=
 =?utf-8?Q?4+/y6Y7ikQ/I19PCCTNM?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?cDV6TWt6YXRGTUUySytzZ1JRd0pGbFJncUlsaGdtUTIzSEtIb01vZEpvazZj?=
 =?utf-8?B?bENsSmprY1RlRkNMSmdoT0VSNlJUOW1BeWpPQTY1cklITFFXNjM3RHM0dFda?=
 =?utf-8?B?ZGFGalhZK0ZUOXJkZG9NTCt4MUd5ZlJCeHJVQ2ZUV0dDb2UxUW1VK2ZtM1hw?=
 =?utf-8?B?UkdTdDZwckZmMmNaSm9tSFVOZGI4TTFqUUlacHA2OGlTQldBQkxhSmJrWXZx?=
 =?utf-8?B?MnRzSW91N1RFRStPREE0c0cydGFaOGJDaDJJbWNPK0lWVTNsU2puQXJYNytq?=
 =?utf-8?B?T1pwTytnUEZQTTlwZ0h1R0Y2RHRtcTN6aFlEeTE5REMvSEgwR3kyS1orZExT?=
 =?utf-8?B?Yy90RzB3SlI2WVoxZVQ1dHRVM0Y2Q2luZkpTOU5hUTlPa2NOVXcrS2RaaSs2?=
 =?utf-8?B?a0o2VUNpOVdyYk1jdnN5SWRWOUg2cnJBOVpTaVQwM0ZOQ2tXSDk2RXpPWkpx?=
 =?utf-8?B?blVFTFJvSHpCMVVXRW1KSzU2WmU4UnU3Z1VYUUV2djl0UGNYRUZ0TU1KMmlK?=
 =?utf-8?B?cFUyYkgvMWxtNlU1akgwS2tnQjRDRDQzYUpRamV3R1M1bFNkUnRIUGxRa3g0?=
 =?utf-8?B?VVdhcVYrSlVKK1MyelRyYlUwS3NCVjRVelZhdXI3TE5QTHYwaTFQTDYzSFVY?=
 =?utf-8?B?WGkyaFlLODZvT1Zsd0ZseklzYXNBTnpJMFd0UVN4Z3FDTFFjSUJ0WWpYaXI1?=
 =?utf-8?B?WmdRVGZPZW84YUVUWE00Q2VSdTJKTVRiS29QWnkrSjY4ZGlDSEhhLy9xbU1h?=
 =?utf-8?B?TkFScU5FTHZ6dmJ1K3pGVzZiWlJDbHAyVHYrQjl5Nmlvb0d3NElFZkN2VXcr?=
 =?utf-8?B?OG01K0FMVWF2aGZGd2lyNTJwODlzMmVQWW0zYTFsbDFoQkJscEtZSjRTeDVs?=
 =?utf-8?B?Vi8zUmJnaWJENllPZEtBV1IwOTFVUUROVGRxanRtUnJ1NDRUM01URkptSDBP?=
 =?utf-8?B?UnNnbzRBblRESFdkZThPNmZFVXNTY3NoY0NkNG1lRkVNQ29LTWxIakpDK1FX?=
 =?utf-8?B?R0YvRW1HVExGMkJzM3B1QUgzVFVaNlBhK1l1WHhGUUVDVWpraEZONWZ3TWF6?=
 =?utf-8?B?TDNta0hkZmJ5K0tMcFJ6RjgzUXBzQ1JkYW91dHFmTGVxWWZMN2xzRGtYQmww?=
 =?utf-8?B?NmxkSmYxTkt0N1hDazlaMCtpTk1xRjdZK2R2NjIrT3U1WVcxL2VMeFdvWUtG?=
 =?utf-8?B?bk5WLzNKWk9uWTBOZVhYK01zUWU2MjZUbnVHSkhoKzhZbTZ1WGkxd2VwMEV2?=
 =?utf-8?B?VFBYWERMTGZ0Qkk5SWQxYjltUHFaSm5PTXkyUmh0MTltcWcvcnZ1K0N2bThN?=
 =?utf-8?B?WUoxYjRpaGlTRFUvdE1JcUNvYzlrMXYxVE5VbTNhSEtSNVBGdndzeXA1K3k1?=
 =?utf-8?B?MWQrVis5RCtiQW1xSWx2SnRKWFY5a01kemdnVVVvbmlrWjFtNTQ5MWllVzBI?=
 =?utf-8?B?OXBsdGt2TlIzVUlqUFNMSzlSN2pyY0hJQXNMeWFpcmdieFdmZHdwTUxRZGNr?=
 =?utf-8?B?cEFSRDF1UHdYVDZvRG9tU2VETkI3bW9nWU11a29aWlRCcHJSTkk0TzdqUDNm?=
 =?utf-8?B?SDFoM25qVGF6QnBkUzJBRG5Hc1pwTGNjTzlhK3pUQ3FBbTVoQU5tTmhEUGpn?=
 =?utf-8?B?MFI3ZVpPNk0xSUEzUWJtNXo0WWxxMXowc2J1TnI2d1ZPc0NzVmZRd3B4Tjgr?=
 =?utf-8?B?a3ZPUFdKdUZ2L2c1bFAvY0I5MkVqQytoaXB5NXpLay9SWWgzQzB1YXlxM3FV?=
 =?utf-8?B?c0t0WGh1akJ3bWFVMllQYTRQVUxtUlp0MmNGemc5c01MaDdGRWt2UFI3dmV3?=
 =?utf-8?B?bzhlY0Z0TTY4ejIxUjNiYzFuSmJvNndLeG9IVHB6cEwvT3NpR0ZRczM1ejlE?=
 =?utf-8?Q?/B34bNCm5UpMM?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <DE38E7F155AC9241890E1323568A7AF3@EURP194.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 8102da03-b488-41cf-6c93-08df67f20805
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Jan 2027 10:28:52.3637
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI6PPFACEF7B636

SGkgWGl1Ym8sIGhpIEFsZXgsDQoNCkluIHRoZSBjZXBoLWNsaWVudCB0ZXN0aW5nIGJyYW5jaCAo
NWYwNzliODkyYzMxKSwgdGhlIGNvbW1pdA0KDQogIGZkZmZlYTM3Zjg1MCAoImxpYmNlcGg6IGRv
bid0IHJlc2V0IHRoZSBzcGFyc2UgcmVhZCBzdGF0ZSBvbiBhIGtlZXBhbGl2ZSB0aW1lb3V0IikN
Cg0KcmVmZXJzIHRvIDlkODEzYzBlMzAzZSwgaW4gdGhlIGNvbW1pdCBtZXNzYWdlIGFuZCBpbiB0
aGUgRml4ZXM6IHRhZy4gVGhhdA0KaGFzaCBpcyBub3QgaW4gdGhlIGJyYW5jaC4gVGhlIHNhbWUg
Y2hhbmdlIGlzIHRoZXJlIGFzDQoNCiAgYTUxYTQ5ZTYyMjM1ICgibGliY2VwaDogcmVzZXQgT1NE
IHNlc3Npb24gd2hlbiBrZWVwYWxpdmUyIGFja3Mgc3RvcCBhcnJpdmluZyIpDQoNCnNvIHRoZSBG
aXhlczogdGFnIHdpbGwgbm90IHJlc29sdmUgb25jZSB0aGUgYnJhbmNoIGlzIG1lcmdlZCwgaWYg
dGhlIGhhc2hlcw0Kc3RheSBhcyB0aGV5IGFyZSBub3cuDQoNCkkgY29tcGFyZWQgb25seSB0aGUg
aGFzaGVzIGFuZCB0aGUgZGlmZnMsIGFuZCBoYXZlIG5vdCB0ZXN0ZWQgYW55dGhpbmcuDQpJIGZv
dW5kIHRoaXMgd2l0aCB0aGUgaGVscCBvZiBhbiBBSSBhc3Npc3RhbnQgKENsYXVkZSkuDQoNClRo
YW5rcywNCkphbWVzDQo=
