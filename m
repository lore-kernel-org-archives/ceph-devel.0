Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.158.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797592982;
	b=ekvCOFoso+A5J1KMsUT3wQUl9iS1jAw4n0RXXL7f/QHvyVnNdvncVD+QVnmQupuxxfcY
	 KlhD27BE5ROvDp6aJeZKoGhFKWBtz/d3w5a7XBo2uQGZrqG0YNb7Z4+zzaOtfB6zj1Dyw
	 /tOuWeMt67KoGECveNxpPUawUSNidzpGaovXF7n9Goyszn/59aEb82e1F9PGxlMCZMPgV
	 2FzBq45ht5Y5i5nsE2AUGjTy0YtDarCc5Pwn4Bb0iHSQnMCOF7Jps6Ufd6Wrt4pLVU2bS
	 96i/HY1xVhAxjadqKAM2C+utgBg2/qCc13AchrfAVp+W8kIkVCMyMw1zFj/G+H3j1nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592982;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:CC:Thread-Topic:Thread-Index:Date:Message-ID:References:
	 In-Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:msip_labels:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ld-processed:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Transfer-Encoding:
	 MIME-Version:X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 Subject:X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 Content-Type;
	bh=veD8xJJK22arCOFlqEoV594oD0AthzSR6FxWDUAl6sw=;
	b=ayE3o16eZP5jv5MyjbLYDoT1kHxtFgSTMhq0HLBraYNW6MjwcY3L2YP57w9+68AFr3Pc
	 f++qzPq7OuAXA+kvJmUYOOeK64g8BRNNy0wfQGDhTNX5UTcibB3SaQGBVMxRJJZGI5HIH
	 e/kHnU3KiqV5BBj4j2TBImVXhmUvd3rVkGQW0iANLHAF8IhWtO+VY3RGfJU5LfkFdZ/lI
	 OBCH/PKDudzsR2B59YaL8XoDvdZYu1jMgj6XROeZ9s90y0CtI5Q1yvmyxPXCAMyI70FGh
	 ec/vu0ywiS747e6qsTKVFACvHaZ4sseA0CHCURdW1P07xpz7pcSWQYUgwx6JAIeYjRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uk.ibm.com;
	spf=pass smtp.mailfrom=uk.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Iv5Dejq0;
	arc=fail smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE66606A32E;
	Fri, 18 Dec 2026 11:23:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AE66606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uk.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uk.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Iv5Dejq0
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7UTs33617045;
	Fri, 18 Dec 2026 11:22:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=veD8xJ
	JK22arCOFlqEoV594oD0AthzSR6FxWDUAl6sw=; b=Iv5Dejq0pQptijRvWA/Tly
	LufSfEL/0I3h1v5j3V1LVSwT3Y8PLZenxN5s6teStIC+1msYa8O1OuZ/QXF4VI6I
	Z4A/1t2AlBS1TJnVzTOG7C+IdYd7AInOwyhcndkI102K7PdvoaXI2HyvhesQK0HZ
	Coeh2WZFvV4AbrxbFMuRwJMO3YnOu+KqKLCMwTjv2U80o2bhOXHhYru5pbKPMS7p
	/GI4wu9wvdg4JOMdce2JcAkyTXG5d8VVr+2kwZEp46OKs7nI2vMEadi2Nx89naq2
	VF+IY0bm4zGK5/JlAECwJC4+G7ln41+OTvcNRT+FI2MFpDF/SoJNY50F2EIi3mlQ
	==
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11012045.outbound.protection.outlook.com [40.107.200.45])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygg7enr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 11:22:43 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FjVqwSm5h2N5xckjTEuYQHkjVrN1e2WaUGTxjBJY80HroCMsuXaYI3d3RwyeoWijd/AHE5KNrfWjm5KhNDNXyfDLnQcWUTDpHq8eZvj8VJgB/Vj6WaJLEqjlfmDykZgyzJ4rrNEOnPszd4N7WoJMcS+ttODOaDjLbLiSu8TL10cxMe4h9k79eQ9+msp8QkWXLg7DCmpSDqZv1LnuGPF9KKj+/NcTWo+SsuYGKXirbxRhI0bW+jSVZywFWfU645BjFADffOGdKQyYlvnO/h+8RsHsEglhyKKhoNPozBs6l2DcXN332QlKUj5hmrokRP8CEL7dMfHHQWi1kGsBrGkRsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F4jCOnESyKUpHoZVLEhyzgIIG2h5yvNNMvfONot6blc=;
 b=rCFAQbwO/t3eNFSb+Z61y27Immwp/zj6Dpnc9gogPGInp4Cm0vU/D7FlYjZmYvNtbiB94evDtORmS7l0YEQ1xRHDN4f0OmwXx2ZOz+PRuA/2ZuHAXBNnYz/7ozim6VqttBEqvY8Ld9sBEwP1SAgTQszJ0vir5vMhuTEm5/flOIWA4qt6COJNYRKthNhbqrQXuFMluVmJjqH8LQ/SCr1PYB9NlzJBQQxQdWjdAiKiVMBLiZlmQxhsFrofF8EIHlL8ThUoTEb9U52QCvR5uBtHXqR3YNawHpT9cSBi5dLNBczwWzrfi1qj2SDIRCDojYnHA9XYECfwYAfdsrna+tKU7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=uk.ibm.com; dmarc=pass action=none header.from=uk.ibm.com;
 dkim=pass header.d=uk.ibm.com; arc=none
Received: from MN0PR15MB5348.namprd15.prod.outlook.com (2603:10b6:208:373::21)
 by DM3PPFE806CBE86.namprd15.prod.outlook.com (2603:10b6:f:fc00::44f) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 11:22:41 +0000
Received: from MN0PR15MB5348.namprd15.prod.outlook.com
 ([fe80::17a8:9348:a0d4:f28b]) by MN0PR15MB5348.namprd15.prod.outlook.com
 ([fe80::17a8:9348:a0d4:f28b%3]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 11:22:40 +0000
From: Alexander Ainscow <AAINSCOW@uk.ibm.com>
To: Xiubo Li <xiubo.li@clyso.com>, Ilya Dryomov <idryomov@gmail.com>,
        Alex
 Markuze <amarkuze@redhat.com>,
        Viacheslav Dubeyko <slava@dubeyko.com>
CC: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>,
        "Gustavo A.
 R. Silva" <gustavoars@kernel.org>,
        "ceph-devel@vger.kernel.org"
	<ceph-devel@vger.kernel.org>,
        "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>,
        "linux-hardening@vger.kernel.org"
	<linux-hardening@vger.kernel.org>
Thread-Topic: [EXTERNAL] Re: [PATCH 21/25] libceph: split EC direct reads
 across shards
Thread-Index: AQHdjpN56mBvn/2vfEKYQ2/YtveK0bdipt6+
Date: Fri, 18 Dec 2026 11:22:40 +0000
Message-ID:
 <MN0PR15MB5348695EF9C9BE7015DE4B5CEC5C2@MN0PR15MB5348.namprd15.prod.outlook.com>
References:
 <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
 <20261209-libceph-ec-direct-reads-pool-migration-v1-21-855629aab191@uk.ibm.com>
 <f85c30c4-db73-4f30-83fa-ee8548035f57@clyso.com>
In-Reply-To: <f85c30c4-db73-4f30-83fa-ee8548035f57@clyso.com>
Accept-Language: en-GB, en-US
Content-Language: en-GB
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=uk.ibm.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN0PR15MB5348:EE_|DM3PPFE806CBE86:EE_
x-ms-office365-filtering-correlation-id: 32a5dfa9-c9cd-4b3f-9d91-08df5cf93a81
x-ld-processed: fcf67057-50c9-4ad4-98f3-ffca64add9e9,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|376014|7416014|1800799024|56012099006|11063799006|4143699003|261009223027099003|38070700021|18002099003|22082099003|260925021311599003|260925022911599003|261026140227099003|261022105027099003|260925021911599003|261026121527099003|261028144727099003|261022075727099003|10067099003;
x-microsoft-antispam-message-info:
 Z4JeoOFdhIk4zabu3f6JNzlKWhF4yoLhrGU71K5+pyMtBnvlgRt9EFERA2lN//KQKamjUtDKX0EDDzm2fg0gyW4zv/CrpVSYOPAwwsfh/HepjEC/DzhvHBpREbHx+aYWQOW24MqN5hGca5BrSGRZoLsKLv/S7vCGJOwSiTpHUqgiU773JClMJZpH153WAKpJ0DMsTEVbzjATn5QULhZlu/sdQOptA7Pp/uIV0N/yfb4/ZERNgpzNhDBTkPD1YZwr7sq1kz4ShO/83RnxtVSEHvjb7CNZatGPedE6n6oomyiwEOl3hv4qWjmP5rXYg25cgpiSIJ0aPZq9zUhbpG/jUykXaHi7l0ZedKm1D9xrgFiVP7OcXTT61tnOBRdRHbyyEMS/1XcDWHYq1/5rq8hsOSBEOZzpP27yAsUU7DaSVo30dLz0m4dLogVwIEo2iSE+FWAjJpS4xMmXZHRS6EaVuFRM3pQ8Qx5ATBfMsA0dJJ62m8Oh6rILQYFzTKgJDv7/m+11hDCaJ5L7cEDk+jnlS+QMv6fs2q4zXDZNHjwvWHrlbcpFf2SQxQIP+wnDVg0I7g/DL8i7gUx7Gyq79iOFbIIUIZdI86N6cwvTMLwd8PZQuxlOgWwvtlJ83UzNKBJY7YwEwYdKbJr3Rj1q5bZKSDCYHPDL39egdNWrHGxfspzQ2KS9R37SPqcs7ovwa+pkqt2N//tPRtn+TwqTMTwJ2CvKxy7KOspJccc+WqNePtA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN0PR15MB5348.namprd15.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(56012099006)(11063799006)(4143699003)(261009223027099003)(38070700021)(18002099003)(22082099003)(260925021311599003)(260925022911599003)(261026140227099003)(261022105027099003)(260925021911599003)(261026121527099003)(261028144727099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?tUNbrdj34eko+k9w10DIQZZeAVDpjEh82ltEnqpEFwcYcBw1736IH9bbak?=
 =?iso-8859-1?Q?PYUW3ytYmc1raTBy5DL3n7+Mmy5qIDzCzS4sZ3XHfkDOrBP9NEJkJadN7o?=
 =?iso-8859-1?Q?LriBbASfpl/fpGpZoVzNiINt+23fAkKp9tPk1jqtSPKDTv6ZJ6HU7UHMfE?=
 =?iso-8859-1?Q?0w3cWzrCDnUyrGE52OHecZlhsqMQYcMD0HAMlQawCuOeguui6mLA0xvJXQ?=
 =?iso-8859-1?Q?6LCcfP94fqQ0uQNHWUQWWtFEG4nKk+JgyWyyfurthLYe94BMCDzLvSzO0Y?=
 =?iso-8859-1?Q?57jn65mrRIObGjottNLrs7cuLF50RTEGHatwVNHeW1CHjdsgkjPshTVM03?=
 =?iso-8859-1?Q?Van69tIq8QSxuX3aRO16NKg+ykPb4XkW5vkTnedLRlpluzEcMDhIQZsazI?=
 =?iso-8859-1?Q?HqVKNT+y+ne/lFtXuZXVMdipgtAsBRCwm/63VJmuIr4RTU4Fvt7RTtrou0?=
 =?iso-8859-1?Q?NEjMSA0FgY4heLE4tGbwxPpqKfFM3FVUyH0mgqe0hxyXU+jqQrgTrlz6rH?=
 =?iso-8859-1?Q?oJHLSkLz+eOR4nszj0iW8F1NOiFny4a3zuHjzz2XhQL05eB/r9PQcEhzcI?=
 =?iso-8859-1?Q?AWye9mMgTfdxlppaBj36cb4rHXl2dQ+t2075c/7xJsCuXJIRdPox1G2UxW?=
 =?iso-8859-1?Q?hIPYX7+JRrEl3GKuZnSmm6hmXkWZlE6szzy+KeloOSeFxdLg7J7oYInS6K?=
 =?iso-8859-1?Q?2tViWUhQp35WC9tMfA1B26+JHczEJdiutlkzvfOblPL+cyL4niWGm1y4fC?=
 =?iso-8859-1?Q?S0I9M/g4Ny69Lgi34R/sySnHuASFU02t+blI2eOMyStSZhh9E0uoUj7s3r?=
 =?iso-8859-1?Q?tIKMaG+gwvEKaGho4mTzy+WTMfYbtzEE1h4UCkygLdShkuWPVprGXqiWnO?=
 =?iso-8859-1?Q?JtZiIaozAtLZetB21Bj/9VCsQga7rGuvv9+qvLXEH4hJv+eml9Su1rZ1aB?=
 =?iso-8859-1?Q?FEjCVGO0HAjTpOgv0ovFZTtFpjOc92zUHf1xZ5AVtpL3UmoCucvieFngzk?=
 =?iso-8859-1?Q?71rG/WQBpC7PPANd5Xs3b9WRrjvZhuKQZLTF2rfZOCIZ68cswLgBs/gXuR?=
 =?iso-8859-1?Q?7GDtCr0LERfZ2QG4+IhDM3Yde2nGXq902U0JqV3jlkmNv9VNHite9BN/Io?=
 =?iso-8859-1?Q?Jzg79x61hMGaz5k+XSRMKHVR0QAlsUz4gVctam4GUDRH6Xkp6mxkRkjSBV?=
 =?iso-8859-1?Q?AU8kA27p8dFcjWCxUbl2wM9Kq9HmNq2D8UEyDrOVzps+0VXUo5jrPT8gVh?=
 =?iso-8859-1?Q?nGDwWyow1dMbCl8YQK1eOlqDOjPflq0cbEQ5ztHaQvMkt+cUMUpgtZdU5l?=
 =?iso-8859-1?Q?YcpiRETLPggS31SccUWPO2U19UrSm8WgBnd5DHn9pX4qggDjuSSUJfLJdX?=
 =?iso-8859-1?Q?/B1yxdCx7XsyCBWfQIYU1kCcjhMsfH1t/vsOUCMCV2iCOD+OXgdtOFt5Td?=
 =?iso-8859-1?Q?7Y864W1EfffIFmE+GlqW53Nxaq9OhhBMi+eGsctiVfTfKx/UUNXypaGcho?=
 =?iso-8859-1?Q?4xDjI9336GDdKsYHM5PVXA5nBsVkbywUONj87LdMd344yKWPQKwJdtKh8d?=
 =?iso-8859-1?Q?bmhFcfTxP4kqi/d9rT0sqvHkqDEuHp5Niz/pGggyoJYXXDx5rO71I1T8iM?=
 =?iso-8859-1?Q?zxq7BBK6799nD/bUx7O6ncnoAfkZnPcPCYyVA3EsHsp8urNuGd22jveNpS?=
 =?iso-8859-1?Q?+4TZe7C+/jIhdL//YxJm4KNLRT4OzYH6wJSei9vPGQBY04FfHiDVxfFbs2?=
 =?iso-8859-1?Q?Jdic1cBte9q7ZyRQRsLX3lM8RMtt8Sf+i+PfX5XRQZl7OR?=
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	Z86IcVlhw8lW68fUg1cPYTT3X79exqm4lRA11+VgdRFwBT0MOi/JLP8BrG7vwjWGJwBdevqnJQffGvkV6kxrIa1/4M0195Y1UBg4py7jhvCV72lJ1bG54e2aCG51v0wSkAud2XHayaBX6dYo4lRN0MZftSnCnW7GFWp32739cT7qI4pSBy6XscBzNx65rbwpsmFa87+VBIHc9rgyyvWpFjNCXDrNOGAJ+krZ+Kv+49Ql+40mnoaovLqrg+fXh5DoQ5bOhCzUowFfvMQnPFU5xFrmkpUK7HA5Gv83lacS54wH8vHO5LFvu/9SgNsBWsL/zkcfm/MvPl+T/9xV6Ph/sA==
X-OriginatorOrg: uk.ibm.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN0PR15MB5348.namprd15.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 32a5dfa9-c9cd-4b3f-9d91-08df5cf93a81
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 11:22:40.7841
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: fcf67057-50c9-4ad4-98f3-ffca64add9e9
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 52A46msokup7S/PKekG+1KJxmr85HdvoSn8BieAHAXfLMwOX2mM8bOh0X5jHTk9/b8fuVDbbJBZFpgcSYTN4IA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPFE806CBE86
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: TybN8P9JCySTPY_GSNhmW2CEv19KI6Qy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX20GgzKTR7+L/
 E7LnsIpo/7xtOJYo7LHZOK5BJknKS02g5lvxKwtq8C5dyGZEAfLWV92bAf7dhkO3My8EBQQ0KuS
 wFUgTJHo6/VTJdgv0m9AMhnM9gf4HAA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfXxCM7NtTsE9M7
 rhhusYg5yKbukbC3jmH4gBXs1c2j2I6Ic/j0stdCGcCU3M5taztGVLYtJWByv5NB4an5rUDaVEC
 8lEvJWbda7PnsZKGDi9bErP+2JTQE9cmYZ4tKMfSOavY5RmNLJf5iUp6XKGv7wc/TuEoVFQ018I
 PdxgwVvSnnV4EMh40dj+56EtWMY0vuhOQRnkWdo5K/ePClxNfn59xP9AI2ocd2qPJQk5Jhs6LqF
 M37ZUJgoa0vbX/b28O7dZuGTUwee2B1o+9WJ2e3YZ3g/zaHlrn0lY6E0dfGtX75GtET75943KBb
 p09jTnA2L+PD69JukTMcUv6bZPZINYE4r6Ro/w7kuHHwX2YDVaLb9gMgxwMSw4C3bjMy37WoXOk
 KL4b2qRrVwJeOChACOawex/9og8DOCl08uEUmu1Jj/eA0uPI0Zj5Gsm/O3BEvl9cXeZ7kK+kZOp
 jX95FEv89+qeg4QLTVA==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b251784 cx=c_pps
 a=HkOkC5mvV7OaefGfpXsf6A==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=m4ctf-qRAAAA:8 a=VnNF1IyMAAAA:8 a=pGLkceISAAAA:8
 a=20KFwNOVAAAA:8 a=wCmvBT1CAAAA:8 a=VwQbUJbxAAAA:8 a=k8hiIdjHOLLVKJjf4Q8A:9
 a=wPNLvfGTeEIA:10 a=j2jfHXP1PwAwKcBWPe_Y:22 a=6z96SAwNL0f8klobD5od:22
X-Proofpoint-GUID: QzeBu0d9MeUVttkjIMqW-z9nJ1aP3RDS
Subject: RE: [PATCH 21/25] libceph: split EC direct reads across shards
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1011 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180043
Content-Type: text/plain; charset="iso-8859-1"

Hi Xiubo,

Thanks, you're right. A packed sub-read keeps the whole range in
extent.length, but its buffer only holds the shard's part, and the
sparse reader already stops a shard that sends more than that buffer
(sr_cap). So the check in sparse_read_overflows() doesn't apply to
packed ops, and skipping them, as you suggest, is the right fix.

I'll fold it into this patch in v2, rebased onto testing.

Alex

________________________________________
From: Xiubo Li <xiubo.li@clyso.com>
Sent: 18 December 2026 01:59
To: Alexander Ainscow <AAINSCOW@uk.ibm.com>; Ilya Dryomov <idryomov@gmail.c=
om>; Alex Markuze <amarkuze@redhat.com>; Viacheslav Dubeyko <slava@dubeyko.=
com>
Cc: Jeff Layton <jlayton@kernel.org>; Kees Cook <kees@kernel.org>; Gustavo =
A. R. Silva <gustavoars@kernel.org>; ceph-devel@vger.kernel.org <ceph-devel=
@vger.kernel.org>; linux-kernel@vger.kernel.org <linux-kernel@vger.kernel.o=
rg>; linux-hardening@vger.kernel.org <linux-hardening@vger.kernel.org>
Subject: [EXTERNAL] Re: [PATCH 21/25] libceph: split EC direct reads across=
 shards
=A0
On Wed, Dec 09, 2026 at 01:41:04PM +0000, Alex Ainscow wrote:
=A0> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 /*
=A0> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 * The shard says where it has=
 data, in the object's
=A0> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 * offsets, and sends just tha=
t data.=A0 The buffer holds
=A0> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 * the shard's part of the ran=
ge and no more, so the data
=A0> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 * is taken back to back as it=
 comes.=A0 Room for an extent
=A0> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 * per chunk, so that the repl=
y seldom has to make more.
=A0> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 */
=A0> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 cnt =3D max_t(u64, div_u64(sub->=
len, sub->split->chunk) + 2,
=A0> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0 CEPH_SPARSE_EXT_ARRAY_INITIAL);
=A0> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 sop->extent.sparse_ext =3D
=A0> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 kzalloc_=
objs(*sop->extent.sparse_ext, cnt, EC_SPLIT_GFP);
=A0> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 if (!sop->extent.sparse_ext)
=A0> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 return -=
ENOMEM;
=A0> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 sop->extent.sparse_ext_cnt =3D c=
nt;
=A0> +=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 sop->extent.sparse_packed =3D tr=
ue;

Hi Alex,

On the current ceph-client testing branch every split sparse read
fails here.=A0 testing now has d9a0be48209e ("libceph: fail a sparse
read whose receive buffer is too small"), which is newer than this
series.=A0 Its sparse_read_overflows() compares extent.length of each
SPARSE_READ op with the size of the op's data buffer.=A0 A packed
sub-read keeps the whole range in extent.length but, as the comment
above says, gets a buffer for the shard's part only, so every one of
them is rejected before it is sent:

=A0=A0 sparse_read_overflows: 10000000001.00000000 op 0 sparse read
0~4194304 > buffer 2097152
=A0=A0 WARNING: net/ceph/osd_client.c:2872 at __submit_request
=A0=A0=A0 __submit_request <- submit_ec_split_read <- ceph_osdc_start_reque=
st
=A0=A0=A0 <- ceph_netfs_issue_read

The sub-read fails with -EIO and the read falls back to the primary,
so the data is still correct, but no split read ever completes.=A0 CephFS
reads (buffered, O_DIRECT, 4K) on EC 2+1 and 4+2 pools with
ec_optimizations and split_reads, against ceph main 0689d850668: 416
split reads, 416 fallbacks to the primary and the WARN.

Skipping packed ops in that check:

=A0=A0=A0=A0=A0=A0=A0 for (i =3D 0; i < req->r_num_ops; i++) {
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 struct ceph_osd_req_op *op =
=3D &req->r_ops[i];
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 u64 data_len;

-=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 if (op->op !=3D CEPH_OSD_OP_SPA=
RSE_READ)
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 /*
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 * A packed sub-read of an EC=
 split read takes the
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 * extents' data back to back=
: its buffer holds the
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 * shard's part of the range =
only.
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 */
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 if (op->op !=3D CEPH_OSD_OP_SPA=
RSE_READ ||
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 op->extent.sparse_p=
acked)
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 conti=
nue;

gives 416 split reads, 0 fallbacks, no WARN, and the same data checks
pass.=A0 Please fold it (or an equivalent) into this patch when you
rebase onto testing.

Thanks,
Xiubo

Unless otherwise stated above:

IBM United Kingdom Limited
Registered in England and Wales with number 741598
Registered office: Building C, IBM Hursley Office, Hursley Park Road, Winch=
ester, Hampshire SO21 2JN
