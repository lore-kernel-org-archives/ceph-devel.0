Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602421;
	b=P/ifum8GL0+kEsI6bsVHt14MsrCqTkW/XwissAFJ6bfWT6bMY9nHXdZr+cjLJKvHZESl
	 JueIaBXrnrqbhQu3azuPTelNYCp8ASPlIa7nZK/q1W3ZqgyIzX2aVd1Cmpdrn/InnNeEM
	 AkhZBHPkEszF0aUDxe/bfitFxXfJS27G/v7ut00Y3n5cxkYhaRHE1x+IlwulxxrqD6YPM
	 oPHhfhvBOpcYSBb8YPI6fmgqL342Y5RriyBNUt3kuO/RLi21DmyWUeR4JWp2ts+zSHcpV
	 VlpmY92RVZzHI7J1tHNaE18VpB5A0p3iOvkSrg++pWPSB+5vmibTFnL+zYtInLRvcQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HOpjtId/AuxdEiql6ulREaRQV1iyxHsuFmqYZhMOS8s=;
	b=fP5JRpZXamQTmOq9I+iH4aMrl/VGF84twMlCvsmk2aRQ0jx7t6luDsc3l9fFqONwvEHS
	 bmtpb+eCvVZxntr7I9Jp6ED7crG/D42BY7Tw63kxiCHRIZ6LtmbJTbpGbBI2EGLiMVOMz
	 JhXf2SaRihjqLiboOERGdGhGzTXeVMW24kWJozJvYcDVddD8Ew+Ct+DPS81ZUZrCyDge/
	 pAiEmREUGkPE9tswtNaT2cFReM8qoFg29uPx46VMu1dr5gFQdqo3BUjJh54zEG6q8HqA/
	 qeSMaybb3PLFBKDMczDWrLz1VPDw5li2v1zUGeSENIdBm2j1EqAjyI215yraLUbrgWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=pI1ozs1+;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FFDF606A33E
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 14:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FFDF606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=pI1ozs1+
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386d1859e1cso630818eec.0
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 06:00:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797602420; x=1798207220; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HOpjtId/AuxdEiql6ulREaRQV1iyxHsuFmqYZhMOS8s=;
        b=pI1ozs1+co7rXw9fh9SciS4Dk7tW1tnzQZ1kycour+yG/Sh/6VbY/LLFNmd7qTjnYK
         8I51Xi7WKa8f2wyM5yjjMKGkwnF0FJ/2HNO65BVkDb8NdR/Vxq+sJ6loLxUqzrYp6prt
         W1WOW8LQkC5FhhHer6XzXPkjPcEOeAyk5mGjXoWzIoSxoEU5FaBGCR58KzBgbzb+YeqR
         Z7KOrBzPi1EmJkIRUC96lkRtNUXEYxHglDk47w76jwyqizy/RINgCgT4gcnF1zje7nfn
         tHTE3gUKQa0y0Z6PCl53vsQ/TmoL4vww6quCIJOxdPO2ohmDiA4erI+yAQBEV/HyX9n+
         K2NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602420; x=1798207220;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HOpjtId/AuxdEiql6ulREaRQV1iyxHsuFmqYZhMOS8s=;
        b=2aqoqroqMC73uTthzx4jiiejSzxC8+QPFxVUi3410VJnAtveZ6Yx6cwp8sheGlIHEY
         DJN6HJkOzLJ+SUiXqxA79GHZetb25z8M9Q+n/RRRAL+iWp/88ADCwaQQ6AQC6hNz65Cn
         oNqW9U8AYkeaCVacVjxCtnykji1+SQ0xNPsoSTBGfvdCcV3y0rn4agE/RVo/42PPvFHl
         bS/slKSlMtxnhNrHqSJfeq7mwrgWKtUNMzzPibOIWOyumHxWSV5oba0OobJsn37kfXVp
         kx4qOMop4cuSWsve+/OuZ9rH3sqqFWCaXtG2CfaE1M1+UT8pxnZa1x4CXkQ+N4vy3lIN
         WqZg==
X-Forwarded-Encrypted: i=1; AL+hErF1Fw9Q3s4pzY3AcHh+QqMcHaW0rZ4nfDQ+rD4ZRRm/lMeXlvZYbe19vPThPJghE3p2p/c+xWxxWh89@vger.kernel.org
X-Gm-Message-State: AB4q+uFIOfQTjFzqB7p3V28/mKdWRm5U1ynTXma0ZyHni4/1xvph63PU
	tpNyFfT8j4nC7pCJwnIdHlg4tIX6Gh5xwNUELrRzUEAm4khWCQK+Mh/uHUE3GuQ70nc=
X-Gm-Gg: AZFdTZeh2fwuYXZOTEhljJHac/GXbXdsBsa7dL6+RwogD4dmVcTSkrRLgLOHWpRzwbp
	dNbxQrUkwgZUJ69LmOq2TrhPPu6KrqVBpJkkWhUk6WZYwrHq/9jV1/DjKofBazRppgur5zMCd/l
	gpc6nNYZEKf6Vr1PYRkVd7FNg1EoGzRyhMpYLcHu7+49LoZ0DHvibWeBfuSTwCSS/Asz9ak7mM9
	6h9zhr0rY4/B4wMi6IVTk4WMSLdHHsdT1LmD0OemyMsnFLZVyVvNAP7gGg77ha1yKZiEO+vJenk
	/m+QOPsjTABx2B+Br4MvEBKkyJtifngS1aankLWWYkC7vXjDUioQGuukCfw/RJ4q2OyuD5gqmg+
	2yMQofDJPPpPavlldcVAuRGSYJVjueFQHDMo8ARKwFRn+yk3dcP5nfghWlNUI8Mpl2+hC+pfGqO
	kuRChA9MbBdyO6MNyAt4PSVCv8LBpQX1/ZtXAOm0eg48OjbSc8rHLXpNrd98ijDhVhLEOFG0xMr
	MCPkz3w5WveCF4tJeWcDOD9PXqZpbh6s489AsV5EiC+cE46kguI+Elvu7XlChKZkP0n8vPpDTYw
	tPdGPShAaiUquoI8hBxwMLzURIFZbbemVRfvkC5ysi0xjfrMKFEj8epUkFelcKSpbVI9B93UPv3
	SdD1J1zqmxlMeiUCHjfq/4lDHoCWi+I5j41UfN69zEogFQwSTbNFOYhcSOqnwaJtkZXu6lZ4=
X-Received: by 2002:a05:7300:1485:b0:38a:2582:f241 with SMTP id 5a478bee46e88-38a658dff0emr10036874eec.8.1797602420234;
        Fri, 18 Dec 2026 06:00:20 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a414b0710sm28610306eec.0.2026.12.18.06.00.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:00:19 -0800 (PST)
Message-ID: <6e9428cf-632c-4546-ad13-d2c4f2ce3ae5@kernel.dk>
Date: Fri, 18 Dec 2026 07:00:18 -0700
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
To: frederic.nass@clyso.com
Cc: linux-block@vger.kernel.org, tom.leiming@gmail.com, djwong@kernel.org,
 hch@lst.de, mcgrof@kernel.org, tz2294@columbia.edu, luckilystar08@gmail.com,
 contact@tobast.fr, idryomov@gmail.com, ceph-devel@vger.kernel.org,
 regressions@lists.linux.dev, stable@vger.kernel.org
References: <20261218080359.19123-1-frederic.nass@clyso.com>
Subject: Re: [PATCH] block: don't take i_rwsem in blkdev_llseek()
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261218080359.19123-1-frederic.nass@clyso.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

What follows below is an LLM review of the patch.

> blkdev_llseek() does not need the lock.  It only passes the device size
> to fixed_size_llseek().  i_size_read() is safe without i_rwsem, and the
> size of a block device is updated under bd_size_lock rather than
> i_rwsem, so the lock never made the size stable in the first place.
> The file position is handled by generic_file_llseek_size(), which takes
> f_lock for SEEK_CUR where needed.

The last sentence doesn't hold for block devices on current kernels.
Since da06e3c51794 ("fs: don't needlessly acquire f_lock", v6.15),
generic_file_llseek_size() only takes f_lock when
file_seek_cur_needs_f_lock() says so:

	bool file_seek_cur_needs_f_lock(struct file *file)
	{
		if (!(file->f_mode & FMODE_ATOMIC_POS) &&
		    !file->f_op->iterate_shared)
			return false;
		...
		return true;
	}

A block device file has neither FMODE_ATOMIC_POS (do_dentry_open() sets
it for regular files and directories only) nor ->iterate_shared, so
SEEK_CUR does

	return vfs_setpos(file, file->f_pos + offset, maxsize);

with no lock at all, and fdget_pos() doesn't take f_pos_lock for it
either.  Until now i_rwsem was the only thing that made concurrent
lseek(fd, n, SEEK_CUR) calls on a shared file description atomic
against each other for a block device.

> -	inode_lock(bd_inode);
> -	retval = fixed_size_llseek(file, offset, whence, i_size_read(bd_inode));
> -	inode_unlock(bd_inode);
> -	return retval;
> +	return fixed_size_llseek(file, offset, whence, i_size_read(bd_inode));

So with this applied, relative seeks from threads sharing one fd can
lose updates.  8 threads each doing 1,000,000 lseek(fd, 1, SEEK_CUR)
on one fd of a null_blk device, starting from offset 0, three runs
each:

	before: final offset 8000000, 8000000, 8000000
	after:  final offset 7981144, 7995894, 7989816

This is the same as what every other non-regular file using
generic_file_llseek_size() gets since v6.15, and read()/write() on a
shared block device fd never updated f_pos under a lock either, so it
may well be acceptable.  But it is a change in behaviour and not what
the commit message says.  Can the commit message say what actually
happens, and that the SEEK_CUR serialization goes away?  Trees without
da06e3c51794 (6.1.y, 6.6.y, 6.12.y) still take f_lock unconditionally
there, so the sentence is right for those and they keep the old
behaviour.

If the serialization should be kept, taking file->f_lock around the
SEEK_CUR update in blkdev_llseek() would do it without waiting for
I/O.

The rest looks right to me: i_size_read() doesn't need i_rwsem, the
bdev size is written under bd_size_lock, and nothing llseek touches is
changed by set_blocksize().  The Fixes: tag is correct.


-- 
Jens Axboe

