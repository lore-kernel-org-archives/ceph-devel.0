Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594227;
	b=kJLeaNkCdLy+fdqmA1tNhko8GymTji43pShphcJ1mQW/bK4aCLyoOT9bMXhrx39x/wAv
	 Nwhex88baZRgkrb6fXGlBX7rjSQrg2MfuyPqRh3epK7J2ItT+XX1q78ZM6Ye3D6R7TFCY
	 wruYBPMOwIvk1fZ4SmIPian2g+Xr4pPpa8E3SvziVtyW6N5+LP3qIPWdCZ/az4JYkK64+
	 Q1wNg+HZDUZfe1tCEOOpA2HWitvIrKcFwZG1izLtoQEpN5sgxmdndZ2RDLX3rPTUhOIaj
	 vo4b4T9gjQpAzxQuGhXxEQDwrpPhmaCfWZfJAoh0+aCbNSJTlyTT0T/QtHoLQ3hK/+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YCH7mbgtLBbvKEwor/S8KA9RfGZDUsdfKLjlTsAdJ7Y=;
	b=TEgWpEppbYP3hhq6+TechLfy4XDVjzMrivfEaSaVUS8Zo8z3LGZNg4wx8Cyc3/uBbQdn
	 fuAvHZttH0+rNOCwqhgtxdnhdFwVaHYUxAjEpv1uq0TtesPeB8FWVcqfuvv9mhGO8Brsz
	 qjgIU77ENKjPsKe1GryQDFZCbRC6tJknGRdrwAmVB7D119EOsfxLIeH1r3zLuwTQxl7K8
	 /ZbImad9nyOVG6/Fp5RJeFGD2aLF/3+tB2whhGA1RtK83SexSti4QVoZlecwEzA5H9Urd
	 JI36sv1v6eR+cGUhyARx1vA3u77c9z0LyhQvGFc0sdX0YsnIlKharn1z6khY2CQBx6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=acTB+gGH;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9963606A32E
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 11:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9963606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=acTB+gGH
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so2001492a12.0
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 03:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797594225; x=1798199025; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YCH7mbgtLBbvKEwor/S8KA9RfGZDUsdfKLjlTsAdJ7Y=;
        b=acTB+gGHFOqFQsAlnI0Wq5qSCVcI4KIvMymOKNdSPDT97vno6TeXReqF39PavOnr/K
         Q0JfOZnEDTkhr73xCDFD5K9TLKHd6XpKFYuH/brs6xJTjLb6l/A1AnbLA+lFCICSWxvh
         DZAAT7lDKdGnF13g0GaAKZcDcz52NDQJyvalJ3gI/43TgXbNnwFxjihFAiBBfH41anMD
         pyTopEhpnXtRtdastHPJ2aAYASqKUYnLAh9tLtX5dUCFiocj2/MXml/6bpvNxQ8T7IKH
         TRt74l6MFiBFH72Q7C741/biUD8lYpMNFNe3+piIsHie6DInDRrrn+h32SBrCyLreIkg
         2B2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594225; x=1798199025;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YCH7mbgtLBbvKEwor/S8KA9RfGZDUsdfKLjlTsAdJ7Y=;
        b=mCYNPNvhGY8TtE1sNaHcXRIH3F3K6ygDK1InNcpix+10+kjIvBEKSwbC4WKsFFIhbU
         pul1mNVt6bE3iEHYryAq9yQTapI0gupL7o/XG9ar5I/9LQzr5yq9OB4rk7yDURsUY+h6
         EY3wGkzabRJF299YqvbQpYPrWvhWeehIDj+LV6VSy3gS9UkSR9dq1ECruMta9mcikW3W
         8Au4NzNh4ha+Wg/mcmWkncUTiom727L3oKWLYLXXscj2qWieiugg/eDwCLgZyXrWNug0
         bccXMnqUv8AWPZMNTaRstpF8ccOh1A0fk+MLHgOtp099Z1MHame+keqQMky+L1+fbpCP
         NPOA==
X-Forwarded-Encrypted: i=1; AL+hErEjay5KDXSBxp2mjuK+A+csJbnNRPgPCdqFxXE+YnqcSSn18wKfyEpRg3TbwUlOtAn8jDkL+tPMLxpw@vger.kernel.org
X-Gm-Message-State: AB4q+uHBU9ZYnGNsG4BbilkQapNkg7CJ3n6w4Swug8+niq8LybqUx9tI
	1wO+IWfsRLNhGvHEBCLxPQPrDeqac3KXNipR34l3hkVBsUvpWIAzIjQCHzACywyqSsw=
X-Gm-Gg: AZFdTZdJ+OF5Z/ijvIQfo04GfTltqeXtbNHDZjua2XDC8mGvmYQSy6zn+fLZY77r65E
	07MjwUkc6uUHhBWXRAlHiySCZCp++e4juJV2IXjtSTkmV/duA2Ege7OtST3C1Wf2X25zR+sJr4p
	wXbU60xIwQWv7tr/aEvBmLE0t1y9yYcvfgvtr5ycViBvSV7/gwrSE0o6zY40U7zRNt3qwFvoueV
	iWb2T8ORpAUIzndLfOEYzSpuhfjZdzUBX1C4avkUj7VJ4EK68m59UMGcAywI8/oe5XB3v078BcD
	IL6QQlBW+Mqr6ha/SRhB27pB4G2C8AX/tWGvtvOOSaE6VZPy79DxL5xw2NubgYLm6moLY4+fjSL
	oQW2rOq7s5OXPDcIu2CJCcTfXTWPuUjz9LcZKGnD2vJ3KxRqrzlEWQyMLCveZbN83xQfx4VltVr
	FCGWxWocgdZKKQN62iUrk/J+QV9KsQF2dMhQczPrtL6a4tSP7aHEGxuThWS799GL1wstStYlkGe
	4rY9e/MJyspr1x2VKh0G2YMt2RhnLCaGzQ+3/0pOAqx7QVZqSFJ+BHkeau895y5Wlg6rZgBkMqk
	FCnC8AOcGDsJ/9E0MMnQt79iRIJChsR7H8rlfT4KvG9fqn56lrBEwZCsl2NcYyAQUVsRsllk1Pq
	s5Wx2m4iXb8tzpjaTxrnST/qRXK/8Z68BCTlo7A2MccyZVysfmq3Cd7Mf0rvbCnTgSnw6VOn0fi
	K//6PADQhMVZBN6rapmjlW49CCx0lR
X-Received: by 2002:a05:6402:3643:b0:6c7:5de1:b7a5 with SMTP id 4fb4d7f45d1cf-6cb358665a2mr2932099a12.15.1797594224702;
        Fri, 18 Dec 2026 03:43:44 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703c94sm10768264b3a.15.2026.12.18.03.43.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:43:43 -0800 (PST)
Message-ID: <669692c5-bf80-4731-851a-d6d04ed7cbc4@clyso.com>
Date: Fri, 18 Dec 2026 12:43:38 +0100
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
Subject: Re: [PATCH v2] ceph: validate split array counts in snap messages
To: Shirong Zhao <shxzhaosr@163.com>, Ilya Dryomov <idryomov@gmail.com>
Cc: Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko
 <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261218045013.18-1-shxzhaosr@163.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261218045013.18-1-shxzhaosr@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Shirong,

Thanks for the patch.

This bug is already fixed in the ceph-client testing branch by

   d43fcb0d6bac ("ceph: bound the split lists in a snap message before 
skipping them")

and v2 does not apply on top of it, so I don't think we need this one.

For the record, I tested v2 on its base with a KASAN kernel by forging
num_split_inos/num_split_realms in real SNAP messages.  On the unpatched
base, negative or opposite-signed counts give an oops (UPDATE,
0x80000000) or KASAN out-of-bounds reads (UPDATE and SPLIT).  With v2,
UPDATE is fenced and the SPLIT message is dropped, exactly as with
d43fcb0d6bac.

Two small notes on the changelog:

- The non-SPLIT rewind came in with 4cafd0400bcb ("ceph: force updating
   the msg pointer in non-split case"), so it should also be in Fixes:.
- The opposite-signed case (N and -N), where the split_inos[] loop reads
   past the message, is not mentioned, though v2 does handle it.

Thanks,
Xiubo


On 12/18/26 5:50 AM, Shirong Zhao wrote:
> struct ceph_mds_snap_head carries num_split_inos and num_split_realms
> followed by two arrays of __le64.  ceph_handle_snap() reads both counts
> into signed ints:
> 
> 	int num_split_inos, num_split_realms;
> 
> 	num_split_inos = le32_to_cpu(h->num_split_inos);
> 	num_split_realms = le32_to_cpu(h->num_split_realms);
> 
> and both the SPLIT and the non-SPLIT branch skip the arrays with
> 
> 	p += sizeof(u64) * num_split_inos;
> 	p += sizeof(u64) * num_split_realms;
> 
> before validating anything.  sizeof(u64) has type size_t, so on 64-bit
> a count with the top bit set, e.g. 0x80000000, is converted to
> 0xffffffff80000000 before the multiplication.  The product is computed
> modulo 2^64 and the pointer is adjusted by 2^64 - 2^34, i.e. p moves
> back 16 GiB instead of forward.  On 32-bit builds the size_t
> multiplication can wrap as well; for example 0x20000000 * sizeof(u64)
> becomes 0 and p does not advance over the arrays at all.
> 
> ceph_has_room() only checks end >= p and n <= end - p, so a pointer
> below the message passes: end - p is then a large positive value and
> ceph_update_snap_trace() decodes the first snap realm from
> front.iov_base + sizeof(*h) - 16 GiB.  Depending on the target address
> this faults, or silently decodes unrelated kernel memory as realm
> state and perturbs the client's snapshot bookkeeping.
> 
> A malicious or compromised MDS can trigger this with a 24-byte
> unsolicited CEPH_MSG_CLIENT_SNAP (any op; split and trace_len are
> irrelevant) against any client that has a session with it.  The
> client does not need to do anything.
> 
> Compute the combined size of both arrays with size_mul()/size_add(),
> which saturate on overflow, so negative counts and the 32-bit size_t
> multiplication wrap are rejected, and check it against the message
> before p is advanced.  This is the same style as the size_add()/
> size_mul() fix for the snapid array counts in ceph_update_snap_trace().
> 
> Keep the existing error semantics of each branch:
> 
> - SPLIT: arrays that do not fit already ended up at ceph_handle_snap()'s
>    bad label through the ceph_decode_need() for the realm info, so the
>    new check goes there too.  It runs before the split realm is looked
>    up, so no realm reference has to be dropped.
> 
> - non-SPLIT: arrays that run past the end of the message used to make
>    ceph_update_snap_trace() fail on the first realm, which fences I/O,
>    tries to blocklist the client and makes ceph_handle_snap() close the
>    sessions.  Simply dropping the message here would let writes continue
>    with a possibly stale snapshot context.  Factor the fence/blocklist
>    code out of ceph_update_snap_trace() into ceph_snap_trace_fence_io()
>    and use it for this case as well, then set close_sessions so that the
>    existing cleanup closes the sessions after snap_rwsem and the stopping
>    blocker have been dropped.
> 
> Verified by code inspection and by a standalone program that
> reproduces the 0x80000000 -> -16 GiB pointer adjustment; no KASAN
> runtime reproduction was performed.
> 
> Fixes: 963b61eb041e ("ceph: snapshot management")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
> ---
> 
> Changes in v2:
> - Non-SPLIT: a split array overrun now fences I/O, tries to blocklist
>    the client and closes the sessions, as a corrupted snap trace did
>    before, instead of only dropping the message (Alex Markuze).
> - Factor the fence/blocklist code out of ceph_update_snap_trace() so
>    both paths share it.
> - Do the bounds check in each branch, before p is advanced.
> - Add the 32-bit wrap example (0x20000000) to the commit message.
> 
> v1: https://lore.kernel.org/r/20261210040643.20-1-shxzhaosr@163.com
> 
>   fs/ceph/snap.c | 82 ++++++++++++++++++++++++++++++++++----------------
>   1 file changed, 56 insertions(+), 26 deletions(-)
> 
> diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
> index 895968a..a73ffa2 100644
> --- a/fs/ceph/snap.c
> +++ b/fs/ceph/snap.c
> @@ -769,6 +769,40 @@ static void queue_realm_cap_snaps(struct ceph_mds_client *mdsc,
>   	doutc(cl, "%p %llx done\n", realm, realm->ino);
>   }
>   
> +/*
> + * When receiving a corrupted snap trace we don't know what
> + * exactly has happened in MDS side. And we shouldn't continue
> + * writing to OSD, which may corrupt the snapshot contents.
> + *
> + * Just try to blocklist this kclient and then this kclient
> + * must be remounted to continue after the corrupted metadata
> + * fixed in the MDS side.
> + *
> + * Called with snap_rwsem held for write.  The caller is responsible
> + * for closing the MDS sessions once snap_rwsem has been released,
> + * since ceph_mdsc_close_sessions() takes snap_rwsem itself.
> + */
> +static void ceph_snap_trace_fence_io(struct ceph_mds_client *mdsc,
> +				     const char *caller, int err)
> +{
> +	struct ceph_client *client = mdsc->fsc->client;
> +	int ret;
> +
> +	lockdep_assert_held_write(&mdsc->snap_rwsem);
> +
> +	WRITE_ONCE(mdsc->fsc->mount_state, CEPH_MOUNT_FENCE_IO);
> +	ret = ceph_monc_blocklist_add(&client->monc, &client->msgr.inst.addr);
> +	if (ret)
> +		pr_err_client(client, "failed to blocklist %s: %d\n",
> +			      ceph_pr_addr(&client->msgr.inst.addr), ret);
> +
> +	WARN(1, "[client.%lld] %s %s%sdo remount to continue%s",
> +	     client->monc.auth->global_id, caller,
> +	     ret ? "" : ceph_pr_addr(&client->msgr.inst.addr),
> +	     ret ? "" : " was blocklisted, ",
> +	     err == -EIO ? " after corrupted snaptrace is fixed" : "");
> +}
> +
>   /*
>    * Parse and apply a snapblob "snap trace" from the MDS.  This specifies
>    * the snap realm parameters from a given realm and all of its ancestors,
> @@ -787,11 +821,9 @@ int ceph_update_snap_trace(struct ceph_mds_client *mdsc,
>   	struct ceph_snap_realm *realm;
>   	struct ceph_snap_realm *first_realm = NULL;
>   	struct ceph_snap_realm *realm_to_rebuild = NULL;
> -	struct ceph_client *client = mdsc->fsc->client;
>   	size_t snaps_len;
>   	int rebuild_snapcs;
>   	int err = -ENOMEM;
> -	int ret;
>   	LIST_HEAD(dirty_realms);
>   
>   	lockdep_assert_held_write(&mdsc->snap_rwsem);
> @@ -911,27 +943,7 @@ fail:
>   		ceph_put_snap_realm(mdsc, first_realm);
>   	pr_err_client(cl, "error %d\n", err);
>   
> -	/*
> -	 * When receiving a corrupted snap trace we don't know what
> -	 * exactly has happened in MDS side. And we shouldn't continue
> -	 * writing to OSD, which may corrupt the snapshot contents.
> -	 *
> -	 * Just try to blocklist this kclient and then this kclient
> -	 * must be remounted to continue after the corrupted metadata
> -	 * fixed in the MDS side.
> -	 */
> -	WRITE_ONCE(mdsc->fsc->mount_state, CEPH_MOUNT_FENCE_IO);
> -	ret = ceph_monc_blocklist_add(&client->monc, &client->msgr.inst.addr);
> -	if (ret)
> -		pr_err_client(cl, "failed to blocklist %s: %d\n",
> -			      ceph_pr_addr(&client->msgr.inst.addr), ret);
> -
> -	WARN(1, "[client.%lld] %s %s%sdo remount to continue%s",
> -	     client->monc.auth->global_id, __func__,
> -	     ret ? "" : ceph_pr_addr(&client->msgr.inst.addr),
> -	     ret ? "" : " was blocklisted, ",
> -	     err == -EIO ? " after corrupted snaptrace is fixed" : "");
> -
> +	ceph_snap_trace_fence_io(mdsc, __func__, err);
>   	return err;
>   }
>   
> @@ -1031,6 +1043,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
>   	void *e = p + msg->front.iov_len;
>   	struct ceph_mds_snap_head *h;
>   	int num_split_inos, num_split_realms;
> +	size_t split_len;
>   	__le64 *split_inos = NULL, *split_realms = NULL;
>   	int i;
>   	int locked_rwsem = 0;
> @@ -1054,6 +1067,17 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
>   	doutc(cl, "from mds%d op %s split %llx tracelen %d\n", mds,
>   	      ceph_snap_op_name(op), split, trace_len);
>   
> +	/*
> +	 * The split inode and realm arrays follow the header.  The counts
> +	 * are signed ints, so a value with the top bit set would move p
> +	 * backwards when the arrays are skipped and defeat the end of
> +	 * message checks in ceph_update_snap_trace().  size_mul() and
> +	 * size_add() saturate on overflow, which also catches negative
> +	 * counts.  Both branches below check this before advancing p.
> +	 */
> +	split_len = size_add(size_mul(num_split_inos, sizeof(u64)),
> +			     size_mul(num_split_realms, sizeof(u64)));
> +
>   	down_write(&mdsc->snap_rwsem);
>   	locked_rwsem = 1;
>   
> @@ -1066,6 +1090,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
>   		 * (with caps) and child realms that belong to the new
>   		 * child.
>   		 */
> +		ceph_decode_need(&p, e, split_len, bad);
>   		split_inos = p;
>   		p += sizeof(u64) * num_split_inos;
>   		split_realms = p;
> @@ -1145,10 +1170,11 @@ skip_inode:
>   		 *
>   		 * Skip both lists just in case to ensure that 'p' is
>   		 * positioned at the start of realm info, as expected by
> -		 * ceph_update_snap_trace().
> +		 * ceph_update_snap_trace().  If the lists run past the end
> +		 * of the message, treat it like a corrupted snap trace.
>   		 */
> -		p += sizeof(u64) * num_split_inos;
> -		p += sizeof(u64) * num_split_realms;
> +		ceph_decode_need(&p, e, split_len, bad_trace);
> +		p += split_len;
>   	}
>   
>   	/*
> @@ -1174,6 +1200,10 @@ skip_inode:
>   	ceph_dec_mds_stopping_blocker(mdsc);
>   	return;
>   
> +bad_trace:
> +	/* same handling as a corrupted trace in ceph_update_snap_trace() */
> +	ceph_snap_trace_fence_io(mdsc, __func__, -EIO);
> +	close_sessions = true;
>   bad:
>   	pr_err_client(cl, "corrupt snap message from mds%d\n", mds);
>   	ceph_msg_dump(msg);

