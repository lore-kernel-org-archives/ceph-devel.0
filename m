Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559190;
	b=L3+GPoMy7l5fkEY2pG1sCRcgPVhcqfuCekcFletaWp+aOhdZfOpMF/MGftCRkhC+kkR3
	 eIQswDz1W8jYj5OYazfkbPj9em4U3GHDkmDdA8c+pED/7xzKW89Wk3jZWoyyMJPOazMBV
	 eF+6Z19VWaewq6CS1jN+47RYEOgZgxWuOlBYVhGWG3iKrjTwrfV1B2ckO3WR/m7zNtDS0
	 tAU5fK6EL+nFbB+5JMIV8kokbIsdnDA40Ohcl2HKKejJbqfMYPZDuq26pPVCekwTVLlIp
	 hGo7dgQtYpZsyDQvp46avpQB9nEvv1Xm2zmXXbzNHzi4COp/KO8y7c4VNJnTX5j+YkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Sjhnov1ow/3FTtMD2fJ+paf5mbxiKwSMTySQfxwlrNA=;
	b=s4Hw0M6XwCfVSZ07LPOd7Hkckwmf6Bv+nog8yMJ+lFPn04LM8hBYUWrQ5b3b7AQ5/Bcv
	 2nZFBY1GIX1Rf/skP85DULVnSn74XXWknPlBs2UZOMmk1bihcWxg52alK8ralvqoBc3ip
	 b+iWdBJkZtM0udltW+mc44ftEzXbRDn7fFcqtezxeyQtRXA4azI1ucizLDp7qD7P/dvgf
	 VYGEKmncRoFrRXG3vySKB3fayA8i7sAZrKThErrLiWYxHo0FT1+crptpvYPOqSl6Chl49
	 XfRS3/ZyV4DFxw2Dg/DTPoXiRSwbM9mDsNUz6m4FCEtfKBUh8DmR32M++37CykTf3bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=OFbCumci;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67355606A686
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 01:59:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67355606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=OFbCumci
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so13510505e9.1
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:59:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797559186; x=1798163986; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sjhnov1ow/3FTtMD2fJ+paf5mbxiKwSMTySQfxwlrNA=;
        b=OFbCumciafo7lGZfLm7L6UCgXxFX5HGDfaMJyqnKQsRNkRRNMqXe5y+UmZH885j41p
         wh2wFGYYmJvQuRNa1iQi/ucAmcLk2XKuUTc+hBnSGn+kkJIcFUJXNIXH9Bl/VPdkPMZj
         eMs1p1M8wtGPh9KFeB+d4rdLIFykUMFMhX2rY3itYGX/p/AS/k8ogKv8USs7cZNQ6MHS
         /DGhbevk/jVOYf6eFEGFWfstXNr2PHLUuexSx9gUXibWL/lYwsK3MiGTBos4tDZ5JOJq
         pl3QFCOjndDK8VpwL64imdqoBcruIVS+5RNV2adMtg4+AuAzsvWSh23Dz2uUTsHn6VvK
         kITg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797559186; x=1798163986;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sjhnov1ow/3FTtMD2fJ+paf5mbxiKwSMTySQfxwlrNA=;
        b=j+htzhC8Y+k0uFMI8RRSOvHOvGS6Nm/kZgMwoCKr5o16hXUKP1EMxtTpMm28ABKfug
         +weRyI4mcbF7XJGnk2eyWOLM2xHc8NUGV7rykB2/tOKikvX769ACJMutQ6FCvE0B/lTI
         LW17yNRk9MiRlbBefrTFSaqPXuldLZXL2gkMaumsTtDLf1jbkTfyNgycLJasGTu+Fnnt
         wx0pBhKjj814P9eGEZMJZFxgFDARJwLomNiMNLNrm8FHe+whZdmM7epjl82DwHzvZBl/
         Ka3uzPlr7akw4MxexCt4j6VJawlOiTE40lwG/Yuu2+Z2a/r4sVG02tqjADIllxfzmMgE
         1jew==
X-Forwarded-Encrypted: i=1; AL+hErFT97rNt7at8fvr8hgw05INJ/ynLjuH4W7Y9MDg2pODKt2JWDg6UgQOy7f/mtvwmxLu9LmyBCNzc499@vger.kernel.org
X-Gm-Message-State: AB4q+uFnC4mFAZTgtbX66nPN4MGFvT2HHmp4zOjEjq0vjPxd+UiM8e5t
	kaQp+SzjYzXsQqZnJbeLPcVoM3fCQHH1miUMV3psGea09Lc/IC+W+e+q6SuI1Tnv5zM=
X-Gm-Gg: AZFdTZdTf/JbW95NKM61R21/NXzxGOPm9w3zylEazcJ4ODP9OM7f+BHSE5FObRnfyn/
	UwbFPEpYgLBoQN1Ywrga4OirJQZS1l7DM0c5/zZS2WQRFGLXquPzd1sHJcNSTj3510gI04nAxnO
	Zf26Vm/UdC0eLJwUjoScFFzdkv8LGoe9EpHyotUV40ETnzrn5+jixyb6LFpMyV/s65Tt2TXGsGr
	O+UjROpMLXM80wHYhtCbKV2ln8zO6TLR+CM0aW0b03uzjPWEbKYGJckeFfI2OpzEHP2sAGeCbur
	52o0GfduSn/cFQ/wKp9lpPe8lalVBnZ0dO44wvpJxxuv8qmiqXY6ZR8fSmlIj71clQ3Jg+iBo4l
	wjGnlDr7bSAyz09Hzzmif6HfG0/CSzVSRdb+HqJVA+PA/sgXRscQwHF8E/gnt2NwfbynqQH7CNF
	TjQqlkXNiJuOYewZAzi+c/rbfLloPzpOF2l8/5jgP8TLYlElBkX+Q38JE8eegkOkYb5a4Za9h3+
	V622VOvj21C+5WsbKBj1iwK7GIM1Sg7DHezRM3jmRkJRT1taoNdhSh3g0EpUIFMTdZTrr6Nsujm
	YoWorDVCUo58B2g5DfKBdBLg/MNqfeTZjCh0gXJxnHIlTn+eOPXcwEklqkg+16jGczOtJqpnwQV
	nlqfrgdbDV9qwxrK+eHAZnr+jqktGKsCpwiR+9bs+Wu38Ocrsji2fvzv46l5mzPLxA2MZJeK5Vj
	KI+/FqPEg=
X-Received: by 2002:a05:600c:4e12:b0:4bc:549a:d53 with SMTP id 5b1f17b1804b1-4bd9e0aedd3mr64930635e9.5.1797559186343;
        Thu, 17 Dec 2026 17:59:46 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm18900617a91.13.2026.12.17.17.59.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 17:59:45 -0800 (PST)
Message-ID: <f85c30c4-db73-4f30-83fa-ee8548035f57@clyso.com>
Date: Fri, 18 Dec 2026 02:59:40 +0100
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
Subject: Re: [PATCH 21/25] libceph: split EC direct reads across shards
To: aainscow@uk.ibm.com, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
 <20261209-libceph-ec-direct-reads-pool-migration-v1-21-855629aab191@uk.ibm.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261209-libceph-ec-direct-reads-pool-migration-v1-21-855629aab191@uk.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Wed, Dec 09, 2026 at 01:41:04PM +0000, Alex Ainscow wrote:
 > +		/*
 > +		 * The shard says where it has data, in the object's
 > +		 * offsets, and sends just that data.  The buffer holds
 > +		 * the shard's part of the range and no more, so the data
 > +		 * is taken back to back as it comes.  Room for an extent
 > +		 * per chunk, so that the reply seldom has to make more.
 > +		 */
 > +		cnt = max_t(u64, div_u64(sub->len, sub->split->chunk) + 2,
 > +			    CEPH_SPARSE_EXT_ARRAY_INITIAL);
 > +		sop->extent.sparse_ext =
 > +			kzalloc_objs(*sop->extent.sparse_ext, cnt, EC_SPLIT_GFP);
 > +		if (!sop->extent.sparse_ext)
 > +			return -ENOMEM;
 > +		sop->extent.sparse_ext_cnt = cnt;
 > +		sop->extent.sparse_packed = true;

Hi Alex,

On the current ceph-client testing branch every split sparse read
fails here.  testing now has d9a0be48209e ("libceph: fail a sparse
read whose receive buffer is too small"), which is newer than this
series.  Its sparse_read_overflows() compares extent.length of each
SPARSE_READ op with the size of the op's data buffer.  A packed
sub-read keeps the whole range in extent.length but, as the comment
above says, gets a buffer for the shard's part only, so every one of
them is rejected before it is sent:

   sparse_read_overflows: 10000000001.00000000 op 0 sparse read 
0~4194304 > buffer 2097152
   WARNING: net/ceph/osd_client.c:2872 at __submit_request
    __submit_request <- submit_ec_split_read <- ceph_osdc_start_request
    <- ceph_netfs_issue_read

The sub-read fails with -EIO and the read falls back to the primary,
so the data is still correct, but no split read ever completes.  CephFS
reads (buffered, O_DIRECT, 4K) on EC 2+1 and 4+2 pools with
ec_optimizations and split_reads, against ceph main 0689d850668: 416
split reads, 416 fallbacks to the primary and the WARN.

Skipping packed ops in that check:

	for (i = 0; i < req->r_num_ops; i++) {
		struct ceph_osd_req_op *op = &req->r_ops[i];
		u64 data_len;

-		if (op->op != CEPH_OSD_OP_SPARSE_READ)
+		/*
+		 * A packed sub-read of an EC split read takes the
+		 * extents' data back to back: its buffer holds the
+		 * shard's part of the range only.
+		 */
+		if (op->op != CEPH_OSD_OP_SPARSE_READ ||
+		    op->extent.sparse_packed)
			continue;

gives 416 split reads, 0 fallbacks, no WARN, and the same data checks
pass.  Please fold it (or an equivalent) into this patch when you
rebase onto testing.

Thanks,
Xiubo
