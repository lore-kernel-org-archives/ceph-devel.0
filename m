Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798186740;
	b=qh/PLgxd9OS1G8EtY4r+CnfnQ/X4cadEeZ9gDfwPj3ZtjTn+td3UW5P6I1O6DcvE4HuO
	 jP64A0r0DiLe5Mkhr8f3GQgATp+Lya/ioEDUk6gFzkdW070R/ddLWdb7CMJz92uGKfr4i
	 zK3SC0dZKEl8Q8bfMGORNUHgLHPMOLvmd/hn10oD0OBO3g+8st+WSA/rISipIoJCp7a6i
	 wihPllbZqGHUS1TTwZdST7vM9rN/CHnHVxqqCPy56HVly2+axH4RslLniDLH4J3BRKL95
	 HnZkzeVPAaaJ6KCm9Gsf04Nycxu8bRkuBxH1DVBNh35pJZL+l1riT2NRVRBUjzVL3hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=U9bpdX1TUdZjm9hXN3LFjjkyFRnseb3NP1HQr5OWyQE=;
	b=XB4yeFjZMcJDKrduLXnzdAXZV+KEYy6yfo0ufd3ci350lmcE+zjiKOYUolJZ9icEWLvY
	 RWXTZtYABkPPtD1UZNIb367RVw5pOIs4G7SUIugyVIaPQ3jEgf9qFtcf1UXaWY4Tc1ZOz
	 8thPbuuAOZ3L9XIZIjCVFC1qhokYCSV4Mne7GsLpoFdMqP5GV4qB3FBaR31GmZQ9w5dWf
	 lvi0GzMKJ9YNXVMr3egc9qxRH8lsUJ+F9YU3ocvAr/kOQgA4owWY5sQsNrOiODggeX0hQ
	 648WXhAUoBY06XZ91X3Vg5Ybon5MGnGuveglackJ+df0ZPTcAqfp3h5eNKPShBkPlgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=KucRYnNl;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DAFF606A31A
	for <ceph-devel@vger.kernel.org>; Fri, 25 Dec 2026 08:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DAFF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=KucRYnNl
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so4248117a12.0
        for <ceph-devel@vger.kernel.org>; Fri, 25 Dec 2026 00:18:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798186737; x=1798791537; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U9bpdX1TUdZjm9hXN3LFjjkyFRnseb3NP1HQr5OWyQE=;
        b=KucRYnNlzPenEpAV9V4bfu2Vej2tCN6ADJK1PjF5OkvemRX8rjqkir5R1ZpdezXScT
         h5JlA4hv85pKwUjQqNrbEW1Py5UqNGhvP7OaBpgSIpEbMH2srcCumblDiRE+TPncl7rr
         QzGo7i0yceZFB4B1lK7lnGctWcnIy6l5jObHnQjSwpk4wqZyl4HtOCw3exHDbz+hxUlw
         Hv/f8FM3E7iPpQvqaRMkVSIp0evJHNyBD/fwyOORUCVzfXYGBvYaSepRRoAGaUsdyJO9
         w8apeG5tY6+iLYKCGovbP/xD2e0nvA+DOwvk6qeoqVfhn2/pvhfalqpAo98PkZavxlhM
         CMzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798186737; x=1798791537;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U9bpdX1TUdZjm9hXN3LFjjkyFRnseb3NP1HQr5OWyQE=;
        b=VIELPoXbkohRHAy7jrl+bizIt5pZXqtGq1YiK83KbuEAmk4f8KEShaoQ+X2dgHH8V8
         KnTqtwTIbo/dyKq8QbLukriwR1dsP7OehCSEaUu42Wc5QokTlRwr/TDHIfC3/JC1AWJT
         NAT6srMEdXxy1jQ5jtBuBUTi8SReDswnFgcCHLy3cljriY342Lic7VrNvN9mfTZmJsjW
         Rc8r3xed+kmloEcLgrW9slvMx6y20hL6kG9U0yIJe+HpTfTqe69iZrbv1JlApCNRLRxv
         ywc1YFtL1kgYJEZsdMsHjCl96MFqra2Clrdup2KpIU1hpL3eBOrJyvDYxji9UrcDp1Ru
         bopQ==
X-Gm-Message-State: AB4q+uH9fbxoZcuSBNs6jLsbz5IXQxjeyGYV5g2UshNXVTJM2WLfeGeI
	r71gp33oW7E0IRC7j0h/+oij5kcYXnn2kiNWFjBHkWKfy65ZA/NiWnLuqxFdq+Wv5VWBWlp/95o
	evsFREWQ=
X-Gm-Gg: AZFdTZfL+DIt72y6I4wRV7qNZev/EgdkF3FzzSJXGZyW2bxqqrwW47yqn/Idc6dOLkr
	RnkFSSuj3lQzp6oaJpgm9ePpXlEUCKwJZRdRQiwcE6Ns0/piLgjbXkyF5jy1e+7quVQoKxxVRl3
	rASS0qFlohvJ/zhbEskEHpvvqTSp3Sb22R48o7ESgixOkVmP1V4N5l2qrvELxOaMqfsnFwndjDA
	Q7T1r1g0hrEnsRODJZvvrysJsxQAQNiX+0xAD5cWOXJIR4+GD3ayh5V4kO7qid2MM+qtfbzQGsp
	DDTeHi/F65vo/rMuhMibmVS7DxwhNEoZq6JYfk9SdLmXOVMrU+bcPTNXOKKi5ElZVNfMuopPyLT
	vzjZEuSxEREOXvv+80BYTNtM7SpKFf/wrymNPDN1yI/se7U8NRbXbGKF/+3dNcGRUTL27wEBkXn
	iKG/0u2CvFpAXMPmgzF4aIHD2UgFG4wT6beGSGH1t+/LZY/bYuA57+jdFl283bX5iDJ30uFC53O
	w9acmQAIeINNFgrig0GMCEoie638fZXdZK8y1BqPl2fSybxs2lkBJr0CIT9FQ4162Xnx9JgdGxz
	JZrrSZfFkC3AYMNTiWnEVEulK16XX1/haxFrRU2FY10fMZvTqYKa9dc1/qwj3/jwBQnH1B79fri
	7YvPIfXgTCDJ5urLXrIctgQtzCmvpjdWx
X-Received: by 2002:a05:6402:4287:b0:6cc:db97:4d9b with SMTP id 4fb4d7f45d1cf-6d30055976fmr6485677a12.43.1798186736997;
        Fri, 25 Dec 2026 00:18:56 -0800 (PST)
Received: from [192.168.1.5] ([112.22.227.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246294ab8sm14599421b3a.52.2026.12.25.00.18.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 00:18:56 -0800 (PST)
Message-ID: <b45a903d-ee91-43b5-ba4d-dfd9acf848e1@clyso.com>
Date: Fri, 25 Dec 2026 09:18:50 +0100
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
Subject: Re: [PATCH] ceph: drop failed writeback folios and report wb errors
 on close()
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <1798096837.6B2CC7C5.000.4jw0dK1rYMz5Z5T@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1798096837.6B2CC7C5.000.4jw0dK1rYMz5Z5T@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Daolong,

Thanks for the patch.  I tested it on top of ceph-client testing plus the
patches queued for it, KASAN + lockdep, with real -ENOSPC: dirty the file,
let the data pool go full through a quota, then start writeback.

The case you describe reproduces.  Without the patch the writer still reads
its new data, another client reads zeros and close() returns 0.  With it both
clients read zeros and close() returns -ENOSPC.  On an encrypted file
the failed folios are dropped as well.

The queue already has Andrew Morton's "ceph: preserve data writeback errors in
fsync()", which fixes the same bug as your "ceph: do not clobber writeback
error in ceph_fsync()".  With it fsync() after the failed writeback returns
-ENOSPC, so that part needs nothing more here.

Some problems remain, though:

On 12/24/26 15:20, Daolong Zhang wrote:
 > +static int ceph_flush(struct file *file, fl_owner_t id)
 > +{
 > +	if ((file->f_mode & FMODE_WRITE) == 0)
 > +		return 0;
 > +
 > +	return filemap_check_wb_err(file->f_mapping, file->f_wb_err);
 > +}

1) After one failure, close() keeps failing for every later writer.

filemap_check_wb_err() does not mark the error as seen, and errseq_sample()
returns 0 for an error nobody has seen, so each new open starts from 0 and
finds the old error again.  After the failed close() I removed the quota and
used the same file again, without fsync():

   open(O_WRONLY), close(), no write     close: -ENOSPC
   open(O_TRUNC), write(), close(), x5   close: -ENOSPC, all 5 times
   cp /etc/services <file>               "failed to close", exit status 1

The data of that cp was complete when read from another client.  Without the
patch all of these closes return 0 and cp succeeds.  With it the failures went
on until somebody called fsync().

This variant marks the error as seen but leaves f_wb_err alone:

	errseq_t since = READ_ONCE(file->f_wb_err);

	if (!errseq_check(&file->f_mapping->wb_err, since))
		return 0;
	return errseq_check_and_advance(&file->f_mapping->wb_err, &since);

With it the first close() returns -ENOSPC, the later opens above all close
with 0, and fsync() on another fd dup()ed from the closed one still returns
-ENOSPC.

 > -	remove_page = !(ceph_caps_issued(ci) &
 > +	remove_page = rc < 0 || !(ceph_caps_issued(ci) &
 >  			(CEPH_CAP_FILE_CACHE|CEPH_CAP_FILE_LAZYIO));

2) With "-o fsc" the unwritten data still comes back.

ceph_submit_write() copies the folios to fscache before the OSD has replied,
and nothing invalidates that copy when the write fails.  For a file that
already has a cache object, I overwrote stored data and let the writeback
fail: with the patch the local client still read the new data, also after
closing and reopening the file, while another client read the old data.

Calling ceph_fscache_invalidate(inode, false) in the rc < 0 branch at the top
of writepages_finish() fixed that in my test.

3) write_folio_nounlock() has the same problem and is not covered.

ceph_find_incompatible() uses it to write out a folio that is dirty in an
older snap context.  On an error it sets the mapping error and leaves the
folio clean and uptodate.  To reproduce: dirty the file through a mapping,
let the pool go full, take a snapshot, and store to the last page again right
away.  The store gets SIGBUS, and with this patch the local client still
reads the new data from that page, while another client reads the old data in
both the head and the snapshot.

Removing the folio there after folio_end_writeback(), in the branch that
sets the mapping error (not for -ERESTARTSYS, which redirties it), fixed
that in my test.

4) A shared mapping now loses its content while it is in use.

A program that stored to a MAP_SHARED page sees the page go back to the old
data as soon as the writeback fails, before any call has reported an error.
Without the patch the page keeps the new data.

Recovery changes too: I overwrote a page with write(), let its writeback fail,
and after space was back stored one byte to it through a mapping and called
fsync().  Without the patch the whole new page reaches the OSD; with it only
that byte does, and the rest is the old data.

iomap stopped dropping folios on writeback errors for this reason, see
e9c3a8e820ed ("iomap: don't invalidate folios after writeback errors").

Skipping the removal for a folio_mapped() folio kept the mapping's content in
the first case.  It did not help in the second one, where the folio was not
mapped yet when the write failed, and the local client keeps reading the
unwritten data of a mapped folio.  So I would like to hear what you and the
others think is the right rule here.

The two changes are also independent of each other, so please split them into
two patches: one for dropping the folios, one for close().

Thanks,
Xiubo
