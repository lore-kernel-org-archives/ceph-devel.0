Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798855813;
	b=gdEhepz4UwhInKo3G0DoR0VbXL1BbhZH2r5t1mGPyrT7Wh7FDfe/q/XfQAqZiUBkeCZr
	 g34VyGBacCoVifiyw66kMDProI5BI7I0Q/+g5hP/+FlV3GuqJOooemgDLZGmaWeoOlSCm
	 A9DUUYUSynzptke9HW63p0NwYUpcSj0PjreWyctCuNJcQt+pwHZdc8DZjEv0tfFeGR+Qy
	 nZ4bUYNjVJZOIxP6j/nCZmCzfhJw4mrXYerByA+7hSt1RWVjzB+dEAgdtKqcuhQrZ/XfL
	 P0UfJGEftVA9dWPQNHjQg/ckNB9pkF/v7Do7te/m+mUvuj6m2ojNEUrEblLh5zG0pHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798855813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=AlLLd9REdMVkocX+z7wN1xUUZA6Khm5lR7HzgZSewgM=;
	b=tvs8rxK1o7Fv3okVj1kwYnDXxl50F7VsL01PV4Je5J+sGc2pzKnD8z3l6C3U65nuHxJ5
	 1QaX+iORUYjZuwEYImkdgJ6DFLe+mhVOfgtdqOUATUFUyzQli4xsDRhH9OH58ufQMAtGU
	 hjYmOgLdgIAC8fRSFcpANJTPwZdRjAJMltHGgKDa7U1u2DMhPe7/XN4t833QuqjH0w1FS
	 PEy3XiV3RhhksLXdWM5E3SgxXnsxmNla6wE9JRLte8xDEfP3SoLU44/tQmBUSG1CInvor
	 RZFXHjE6aYm/kHxjWAMZqFav3ti0A+63tXmVJCJEiOToiu2WgA5k3CFS+hJTJ6ZvSMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=fha7VXPb;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA4C7606A31F
	for <ceph-devel@vger.kernel.org>; Sat,  2 Jan 2027 02:10:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA4C7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=fha7VXPb
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bf3f0d44e6so22058305e9.1
        for <ceph-devel@vger.kernel.org>; Fri, 01 Jan 2027 18:10:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798855811; x=1799460611; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AlLLd9REdMVkocX+z7wN1xUUZA6Khm5lR7HzgZSewgM=;
        b=fha7VXPbiyOKgMrlchUTmH5y9obwwXLqud+UqGmtqVR/80XvsgTywga0QNSINNp0TG
         0Zpw0EIinSn7Dx7U6V8x0lEZ8m0h1TU45COFpSZUMGJEqg1BLGXtqlkqjPIP72mpddB+
         lurcfppfnl5ZowJROReog2eG/ay0vcWBTnhksfkzobyb6x5NEWL3UHkkJxROxW1dKuo7
         AV5H7k866nCoNTrQF2ZaCev2ADBs0JjfFd4AvDUJZHkLYzjo7zL/e83TWTfWhxEWlZoE
         jYg0DxOGK6bSHJAQfFAKNYclY6TaBoCAUhDvkzirjgx/NQEmZBFlxglJ/+SauS5sirwy
         M6SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798855811; x=1799460611;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AlLLd9REdMVkocX+z7wN1xUUZA6Khm5lR7HzgZSewgM=;
        b=q20CasoLabOdw/MXy4cJR8paZhTALPTLz4ZZNdkcZb61Wj1fsw28hBIWgsudEx0JDT
         vgrWSZZA3LfmaQl9N/AgpcVIISo41FkLLXjxwRZA013OWyQ1av+RcE0oNTNFxJxRfmTK
         F4m+DQ2cFlRWNEKfO6K8bNPQpyDr/jCtdlPp2AcFTEnHT9XAROt9t8MSSe8pxsFKHNWP
         MV3OBvDQL7lAuE/DkT8ia03HoXFc5+bpn512Q/7JvrQiqoA0OYySeFV5f2HxDD8+67CM
         1LRn3V5mnKfBEoH13BV24tidIy+Ei5wqaTUkU/LqdUAtUUZ89IHHnbGgMyzkS82H7+io
         eHdA==
X-Gm-Message-State: AB4q+uHQcQWCuQFm75JApDVP1yu5u2bXTw0Djbk5dd8hZLkRrydVp6DW
	jIkVEmRGsFQ808qbzln7AGeViHoRpxlmQz4DccLw5JFzQH5ypQjqLf1VCxJFvCIoADUpiw4s4WJ
	hTqQk/70=
X-Gm-Gg: AZFdTZeRhaCgRcuP/jTU97wDor43+ujWGPJ3XYQJcm5E7cCTLERuFkMisXpbbt2whlf
	YZwSjp1BmHYXM75Uq+4TUjVy80cePkjEz/Uoz5E9q+TXA4jHGyqMJeiU3MAAA3nfx5RC/4j54Gh
	LA7GBurq4qE4o9MHUs15ZfWmpzOsxR3bunD1Dm9pRoerJPK6MIYLx3nNdMe/bTs9Sjx3t8bFCJG
	fWXXUALg/hKieoj1SZD/51SE+nUpIOREeEnTGS1HDx0OdCGlalRwspV03Xk14pfzELnemyzx/Qy
	2Lraxy39bNoEGP5o4zToDFApkEgm4BOsXNrnj87VLau1VTlJSpx5NmvIVpi99nNFbp2zaYMxm3Q
	LSS0kpcoMgfQ6hKbY8PnOolUK9CsmWs32p/vtX1B3bWGBYVhwGaKQFjUJcZfyL7h0pA61p7DoTb
	zRi3ZxX7Kc0uYFgsuMmDAmDBf5ZzLMcUqOGgpB3qo3V4wFxkrbnxLTyPpp/t3OsjYgE9oExFqkd
	YOUEp/DohyuW54jAb//Gpsja3A3HNmLi4CxNfgHk9CVx0UMuu0p3SNQAnnyq0ov4MkRcBPDBXPf
	Ddprt1z9JxNkpumTbS3IN+2rANM5VndtD9fbxkSJR0zrVyNRyu38Drc7jrqV8kvaEDWuw4hhQkA
	zKt1OqMfWR5vvR9cm50atPa3hFw==
X-Received: by 2002:a05:600c:a305:b0:4bf:3357:2ee0 with SMTP id 5b1f17b1804b1-4bf3357305dmr214069435e9.10.1798855811292;
        Fri, 01 Jan 2027 18:10:11 -0800 (PST)
Received: from [0.0.0.0] ([2a01:4f8:c0c:e703::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm1062548135e9.12.2027.01.01.18.10.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 18:10:10 -0800 (PST)
Message-ID: <a72fbe55-7263-4863-9603-cf150c156080@clyso.com>
Date: Sat, 2 Jan 2027 03:10:05 +0100
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 8/8] libceph: don't reset the sparse read state on a
 keepalive timeout
To: Alexander Ainscow <AAINSCOW@uk.ibm.com>,
 James Sawyer <jamessawyer@outlook.com>, Ilya Dryomov <idryomov@gmail.com>
Cc: "ceph-devel@vger.kernel.org" <ceph-devel@vger.kernel.org>
References: <20261209-b4-libceph-revoke-fixes-v2-8-6708829b13db@uk.ibm.com>
 <DU4P194MB297126FA8EC44C4724EFE25BA72EA@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
 <MN0PR15MB53482EFB1794F1DC2CFC1D19EC2EA@MN0PR15MB5348.namprd15.prod.outlook.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <MN0PR15MB53482EFB1794F1DC2CFC1D19EC2EA@MN0PR15MB5348.namprd15.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 1/1/27 6:58 PM, Alexander Ainscow wrote:
> Hi James,
> 
> Thanks. 9d813c0e303e was the hash in the testing branch when I wrote the patch, 
> and the branch has been rebased since.
> 
> Xiubo/Ilya,
> 
> Please can we squash these two commits together?
> 
> Thanks,
> Alex
> 

Hi Alex, James,

On 1/1/27 19:02, Alexander Ainscow wrote:
 > Thanks. 9d813c0e303e was the hash in the testing branch when I wrote the
 > patch, and the branch has been rebased since.
 >
 > Xiubo/Ilya,
 >
 > Please can we squash these two commits together?

Done, the fix is now folded into

   fd2e5ea7b58d ("libceph: reset OSD session when keepalive2 acks stop arriving")

in the testing branch, with a note and your Signed-off-by added to it. I
also dropped "reset the sparse-read state" from its commit message. The
resulting tree is unchanged.

"libceph: reset the sparse read state when a reply starts" comes before
it in the branch, so there is no point in between where the reset is
missing.

James, thanks for the report. I checked the other commits in the branch
too, and this was the only reference to a hash that is not in it.

Thanks,
Xiubo



> Sent from Outlook for Mac
> 
> *From: *James Sawyer <jamessawyer@outlook.com>
> *Date: *Friday, 1 January 2027 at 10:29
> *To: *Xiubo Li <xiubo.li@clyso.com>; Alexander Ainscow <AAINSCOW@uk.ibm.com>
> *Cc: *ceph-devel@vger.kernel.org <ceph-devel@vger.kernel.org>
> *Subject: *[EXTERNAL] Re: [PATCH v2 8/8] libceph: don't reset the sparse read 
> state on a keepalive timeout
> 
> Hi Xiubo, hi Alex,
> 
> In the ceph-client testing branch (5f079b892c31), the commit
> 
>    fdffea37f850 ("libceph: don't reset the sparse read state on a keepalive 
> timeout")
> 
> refers to 9d813c0e303e, in the commit message and in the Fixes: tag. That
> hash is not in the branch. The same change is there as
> 
>    a51a49e62235 ("libceph: reset OSD session when keepalive2 acks stop arriving")
> 
> so the Fixes: tag will not resolve once the branch is merged, if the hashes
> stay as they are now.
> 
> I compared only the hashes and the diffs, and have not tested anything.
> I found this with the help of an AI assistant (Claude).
> 
> Thanks,
> James
> Unless otherwise stated above:
> 
> IBM United Kingdom Limited
> Registered in England and Wales with number 741598
> Registered office: Building C, IBM Hursley Office, Hursley Park Road, 
> Winchester, Hampshire SO21 2JN

