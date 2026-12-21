Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797815550;
	b=Erhl974y/vsMMiLCEqjdT8PtrCYWbkswmU1jmVvbQnN2Nlfis+EmFKHRLgzO+nIyUgdC
	 y+UkaOLQSUieYBux0s0fwBI8wbGFAWuqilHVhxCdC+FwhLzdTCQpoTAmCbSawK/XB2aEh
	 dBFnsVWIV79g5BmmV5IonjeGISzpIaHCtOQpkTSI/AhCrpDoxpaXLZVOlmkW7dYIlan5C
	 kZyZvwXpDXsP+Tx8Ha9YsWAeDt95kovpdJcHkj9OS0G47yrl9uO+wo390Zx/7jZpBxztt
	 H6IKlqd4ha7L6vdMzBd2JpAxwp7b5t5pmq9tAT0/cjtkrxGmOt0ImKsqJz/LvFSrdfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797815550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=f6PFcad9PieAJCT6ZGXxKmsh2uiRo8EUtoYUs37ltcs=;
	b=Nbtcm4JYGh+vYtzfcRDPz2mEP5ND283eiFPsqlyv+hj3bBxgwwYIzyR0T731kxQLbFp+
	 MeamG43qlkoTmt7gwG9hXGOvZJ6ZeKmkBnh57kHjqSnR5ldZC8c6bU87p8zefnoxX6ifO
	 j9g2tuEjG5GH5ng0NylOFZ+zc99DEdMEv4nQPUXeLoOSkrpk+C+X/gvhpabaeN1mghh4I
	 uDDB+fxaJ6731FTvOXpb2F/WCX4XH64sg7Frc5SNMDtEsa5uI0wpjXc6CpoWCZPM4zspd
	 1Ssa5dS+8mmnNF6TYVnn+8NAj8nSfKDipACEvA00P1/HhAk7xnVHQCxg7c2cCUpKEqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=azVMlwGO;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B483606A31A
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 01:12:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B483606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=azVMlwGO
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so1160985e9.3
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 17:12:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797815548; x=1798420348; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f6PFcad9PieAJCT6ZGXxKmsh2uiRo8EUtoYUs37ltcs=;
        b=azVMlwGOW6d7MFcwlcGsfgBSWBVY46x8ZCfIU6Rnh2spq6HOu6UP0GD6bK//E2sHoN
         CyRdIe1v2QD04MAEbUSV+xk8VHctUQ/yUxFiKDt7rrtrkvr4XUn6YPeBp2r2Pvsyzf8B
         o9tOA45DRQanaiCJF6Gl+D4YqkmZ7CBogL+asirPsNvurgEmJEdagdYuoMRMFl3g3DUa
         +b9KYWdjUX2U5VRFm8F50NX8degENbwDE58uBiPVZt5DVHDwXy2DKVrvk9NOGd7P4usK
         cVfIQ6j5Xb0sDp5TEP30P0D4758PD9cq9kn94jgos4+L54Z/rBD5mdSwBujyMrjVepm3
         mFUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797815548; x=1798420348;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f6PFcad9PieAJCT6ZGXxKmsh2uiRo8EUtoYUs37ltcs=;
        b=O5WvZzNPDEfDYbKO8ikzvEoE+ZNaxCr8fkEumlVeu6zQB5HiveWjMelImejm01fjiQ
         anqxd74q3ttwSGGbtJR3yFIAK4JAxKLh4kdSVWTKXtxgg8F4PG1IC/WGq4LL895ni/gW
         39zSZxYMVR+aVSIi8EstSEOzvE4UtsORXlqUkV6kMhfs9YiwhB2H4rSeH5RE71dCgNVv
         i0s94LzLIS9ybVjlxQug2VjZC4kw3Yb6z4GFEZN4INQJkmCVLodx4hCKrgSJ/Igt7Oqh
         2EeADxHr8HRyMNchYiNXDttKdVvsF1IzvuD41uXg5ZMJ6pVDI/e0ir6/mM6bBstG70sU
         v5Yg==
X-Forwarded-Encrypted: i=1; AL+hErGzyowKO+gmM39YiyKW4qfFHnLVgPIF7VPsIshrZBbU5spe36TNR0adD1txsf4m6CMOXvCdALaoMNa+@vger.kernel.org
X-Gm-Message-State: AB4q+uHVOILU4CF8I2MPaGpV8dlIXRpy9ZgX59xWAQngwL7oKvKuFFY9
	Yzd/8k13CnF38JOZPm/ALS+MN/8qUwuK2pFpSqYXWgC3UTludHEj+H8OZuaWeYdOvWawiVlJG5u
	VJKhn0Vg=
X-Gm-Gg: AZFdTZc8xhztev49Q+OQXdVI+lGIuJz9oly3hmXHlBmGKZdWvreJAQiBTD/T4tYLAvz
	bJmpfZB4dMZ9kQr2Z4eDGKwJkQamHGbIfx6+OiI/TAskcBAY+64WUoTmhyvOju2PKbMPe3y+wpm
	xZABk2smRn4lIQdaBbDN635wiUzOXIUZgE8i4MfvmAq41xSwmD0cv5vN6J3pGXHGcR58HzTox/m
	1UDpRWFjkaRMPWsmSEILlSEbORYXbRG3BC0mO8r0N62PjxwU7UwK0Zt6l/GmSgjieSkW4leyVjQ
	mbH62rIw2dUAZxC7kL31p1IG+UP0oblFViaYAur8uN/+WZ0Z0qVjTBhy38O2spKt65UiW5tSoVS
	ObVllKM315GIt2Ba7bECF5sf0nsp6FEG8P0ujZERBtQH9ZYhFOXYZaqyZJs6SoqDv30eyr7Xxu7
	2uJrSopEUbW2xeeLMnlSMBurUEuwStVN1OC8hsYZ6UqZlkMlc4GoH66ll5Pxa6y220B9rE+Tlxj
	4It+hcB7Od9VGWPcu2X5p79J+6eIN16XvQEUUIYWdIFbpDj/3tVHry92/jTBlrFKbOlPddlI5Fc
	1BpEF9xB9AI9N7XrX5yaCs83H3H4H5yXKPiBsBys5C10vWDwM+D/8H0SrDOd1fIlr3rsY3rjtjs
	ISfLZcg8qtHEcqYVkpPTqk3mWbzjBIhQqacMVw2swBEprQcwGi6ZUAGVzE3bwIWpeViS/2OZIOU
	UMhSTXqgY=
X-Received: by 2002:a05:600c:4e54:b0:4bd:afed:266f with SMTP id 5b1f17b1804b1-4bdb2546ce7mr91239345e9.15.1797815547917;
        Sun, 20 Dec 2026 17:12:27 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4fdc52sm32567555ad.27.2026.12.20.17.12.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 17:12:26 -0800 (PST)
Message-ID: <4fb938e4-2d7d-40a4-b92a-e3c63822fe40@clyso.com>
Date: Mon, 21 Dec 2026 02:12:22 +0100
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
Subject: Re: [PATCH] ceph: validate fh_len for FILEID_BTRFS_WITH_PARENT
 handles
To: Zong Cao <zong.carry@gmail.com>, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org
References: <20261219134039.3863393-1-zong.carry@gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261219134039.3863393-1-zong.carry@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Zong,

On Sat, Dec 19, 2026, Zong Cao wrote:
 > Both ceph_fh_to_dentry() and ceph_fh_to_parent() handle
 > FILEID_BTRFS_WITH_PARENT before checking fh_len and pass fid->raw
 > directly to __snapfh_to_dentry(), which reads all fields of struct
 > ceph_nfs_snapfh (28 bytes, CEPH_FH_SNAPPED_INODE_SIZE u32s).

Thanks for the patch.

I tested this on ceph-client testing (52117d176e39), KASAN kernel,
CephFS from a vstart cluster, nfsd in the same VM, with and
without the patch.  The handles were taken with name_to_handle_at()
from d/.snap/s1, d/.snap/s1/f and d/.snap, then cut to 4..24 bytes.

Without the patch, open_by_handle_at() with the short handles gave 40
KASAN reports (slab-out-of-bounds, and slab-use-after-free when the
read went past the kmalloc'd handle into a freed object) in
__snapfh_to_dentry(), warm and cold dcache alike.  Through an NFSv3
re-export, a crafted GETATTR whose ceph part was only 12..24 bytes
still returned NFS3_OK for d/.snap/s1: __snapfh_to_dentry() took the
missing snapid/parent_ino/hash words from the svc_fh buffer past the
length the client sent (zeros in my runs), so no KASAN report there.

With the patch: no KASAN report, every short handle gets ESTALE from
open_by_handle_at() and NFS3ERR_STALE from nfsd, and all of them are
rejected by the new check in ceph_fh_to_dentry() (fh_len 1..6, seen
with a pr_info added to it).  The full 28-byte handles (directory,
file, snapdir) and a 32-byte handle still open as before.

The check in ceph_fh_to_parent() never fired in these runs, as
expected: exportfs_decode_fh_raw() only calls ->fh_to_parent() after
->fh_to_dentry() has accepted the same fh_len.  Keeping it there is
fine, it matches the FILEID_INO32_GEN_PARENT branch below it.

Tested-by: Xiubo Li <xiubo.li@clyso.com>
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo
