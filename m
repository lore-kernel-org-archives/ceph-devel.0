Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662485;
	b=nBl+v3eFegANPBDxqrIowdOQoAXsmjR0CGboILJlJ0KgAzbTFbtw0/Nl9GB1uJlMY0QF
	 oWPnL7ORBMrcnFbIP298RgM8lrTvKT1Oi6ce7FCl+PPa8ukBpv8c+UlvkB+BC+UTcaLPU
	 jhFKIQ5PH5xdELfkylchb3yjoovk23SEBkmhqFatCCm3ozSTWtzhXptG7Mb2fIWUzDUpB
	 yCytxCcpdmuonq4nXw8dTF3RsBRrEMyN0ogjQy0DIItXBf1jPoqglulfcW2Nr13l/tD9Q
	 skngnMvuPWodUSGEahNnZn53UZzwpyXgANewqry5ouC1XwfS1awW6DH0eouqpe00pVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=npkcT5zFfkIAM9yPiiJZXyeZHrUVKSJwNhFWLMEQcTU=;
	b=DW61e8T6sW2nAOiLWAWxUd+X9OgPAtc8w1Ky2suygtu+xww5Duz+QAqTe0L3V86d0/bK
	 y3c2UmIpGKpsVcgISxUGQcpegSYpEgXKUMftnsZPeB48wTsQ3NWuw7jLz7gG4H9/+k8bx
	 c2b/UxBzhZE5gBucCM09/VpGHFhbqONsOzgkd4XWng55SQIVl3cu9rpxujSQTWjZr7cD8
	 /h53swHm/HLEVJ26WUaG8r+rtDkPE0bCI2B2+/cQso5nAUG4VIbSyrW7ry+6EqMzTdu3K
	 eGfMu3Oys93TkTTlqmYm2BSomaVCW+gGuOThfk6k2FLX7C+J4wF5GQBHBZnPysQkL8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=MavTkG2E;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F15606A32D
	for <ceph-devel@vger.kernel.org>; Sat, 19 Dec 2026 06:41:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8F15606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=MavTkG2E
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so18782945e9.3
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 22:41:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797662483; x=1798267283; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=npkcT5zFfkIAM9yPiiJZXyeZHrUVKSJwNhFWLMEQcTU=;
        b=MavTkG2EWMlCdz92+ZJzxvU/utX8vAgHZ74uvProjlNwaDadIEtRrGC0e2g5JKLTli
         Z5qguaZzQpntXVqpT+T6kJ136/n8Bzne8VpWeT0CzNsmKYB4JUzh5WCu9CbLw651YuHG
         wO23vM5KHU6Nx9zzN9mMuYEqX/y2q6IyG5HLxuGA/twbMk9aAtduNiTtjBfP9c58Q0so
         gpHwq+9k2nP56ypGw8LnrKQ/9rSVJk7W1SymYY5qEjueLcSh54ScczYh6tKQ8VUtAcBy
         PQ5gcCgNX0XJL/hqUnc8k+tOZfH2JKdHZP1Zaa+btPtqlUQXKA5lKOy9WKNDhmnC3WOI
         tkWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797662483; x=1798267283;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=npkcT5zFfkIAM9yPiiJZXyeZHrUVKSJwNhFWLMEQcTU=;
        b=0o4UF0EBSinM0NTt9Jh2h8fQqKHZkz0lZYjUPozvaDbNdy5HcBPh3FBS9/9pnUmse1
         ES+lwCTishyPPL7UaTOUg7FVbSpg+PPIxE/G31P/CQYuTLF9F5XClpbpZPmfyReo6y9S
         suIMbj6Zf0udKUnYX4RMnEmNX544hLVkUnSv76+PMC7N5OnyFReTlGi69KzwTGaZOq+j
         EgmbfWDYO49lS4cRRpOboHopRfIKJz5uJ3YTKb8yXUm3IvM3XdAzHlABqlpcYlkapoxZ
         qbrjrA60oYUEvsdvsro4ZZPjf5goTQYCzmC1fUdsLzDX0wJo+hvaMcFR0zcII7OCT+Kl
         cp3w==
X-Forwarded-Encrypted: i=1; AL+hErHJn6ziwAfKQnlpYX9zqp+D3z+q7Z1H1HZzr9QVJ+Oz8ftK2eW88U+pjj+mCp5lX1u6ou9bpE+56TLx@vger.kernel.org
X-Gm-Message-State: AB4q+uGyqV4b0DZkSuZDyzbAlCPw8meWhci/VQPwuezyGJPnPENka3ED
	d5Sf/D9lW2GYGT9Kuujp+TeIcE3SUlpOx4SfL2Hzv9Y5PhGRgPIRGb+0oPep3lMPvwM=
X-Gm-Gg: AZFdTZfYhKerRxxuZRf4cVW2mRPUULeEfWh2GPULW02HriSJ5mjjDf242OVbwa+JHoO
	JaZCrW6hb8fbDzY+yScOab5W07vH2LyueUQqXhpWgiXAQpN7WIq5WC/m5WsCNnZMEhwRKyJW4I+
	YP9yNz4c88+A0WSdrI33QVyJo+OQxik0NMzxdRmD6+ft5/OKwTtvQUBHXeCuLtAkRPhEBRSpcWa
	4mm1j6QOUONIXzs+1YkDf5BgqeVjgDYRlDbShsW2dqBpV26xYPFFcRoBQvkD1v9flDYmgQBsvOI
	atvFip5ecp0ynTaSS5eLdm/fTfWEEQ8IpABe0atZ3VDiOEfNNK7DZZMb02b4JOh9WS5NVEj7HDS
	pWUY5JCHKXWfCPdz0OquhVjM7xLi2FqPtF5p1S+jhMOPx0bpysZerpUMw+R51Cecag8Y+aJFG8i
	leLHqg+kZeItY3ahBhVayhwE+J49sgiqx3J5OOwimX2vl/+fNBjwJ9wMkGEQ88tIY5QKH6Tf4OK
	zCw7W4eGmKHe/2LqUuIAXugp/Zpf57B+F57As2aSW0qPy3YppAbztR46PiHJMhXZ6KevDD/82II
	satgZJysUlTesR7PNG1KxzN/9q1qBGf5smlMhmeIjz4uhYHwk0niS15HFtT+tPLwB0LwPDTX+a5
	ndmo2vUdsYQFSuKbXzu0duVKcHUhR1mTxDIWjuFJqtcbseZ4y0N0eRgb1OOCauotWLZAuZhwzpQ
	1/p4RTZhQ=
X-Received: by 2002:a05:600c:4689:b0:4bd:97e8:ff39 with SMTP id 5b1f17b1804b1-4bdb256f886mr11333695e9.27.1797662483174;
        Fri, 18 Dec 2026 22:41:23 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060c855sm1431722a91.4.2026.12.18.22.41.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 22:41:22 -0800 (PST)
Message-ID: <b08c8359-0a79-4dae-ace4-34b1de4a9556@clyso.com>
Date: Sat, 19 Dec 2026 07:41:18 +0100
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
Subject: Re: [PATCH 2/2] fscrypt: don't report errors as policy violation in
 permitted context check
To: Chao Yu <chao@kernel.org>, linux-fscrypt@vger.kernel.org,
 Eric Biggers <ebiggers@kernel.org>
Cc: Jaegeuk Kim <jaegeuk@kernel.org>, linux-ext4@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, linux-mtd@lists.infradead.org,
 ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261218120533.2866891-3-chao@kernel.org>
 <20261218120533.2866891-4-chao@kernel.org>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261218120533.2866891-4-chao@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 12:05:35PM +0000, Chao Yu wrote:
 > Let's introduce fscrypt_check_permitted_context() which returns 0 if
 > permitted, -EPERM if forbidden, or another -errno code on error, and
 > convert all callers to it, so that they only warn on and report a real
 > policy violation, and propagate the real error otherwise.

I tested this on ceph-client testing (52117d176e39, 7.4.0-rc2, KASAN),
with a full kernel built with and without the series.  The test
injected -ENOMEM with failslab, limited to stacks through
fscrypt_get_encryption_info():

   ceph open, uncached child:  before 1/2: EIO + WARNING
                               1/2 only:   EPERM
                               1/2 + 2/2:  ENOMEM
   ceph rename into subdir:    EXDEV -> ENOMEM
   ext4/f2fs lookup of subdir: EPERM + "Inconsistent encryption
                               contexts" -> ENOMEM, no warning
   ext4/f2fs rename and link:  EXDEV -> ENOMEM

A real policy mismatch (another key, or an unencrypted child) still
gives EPERM on open and EXDEV on link/rename, on ceph.  There was no
KASAN report in any run.  fs/{crypto,ceph,ext4,f2fs,ubifs} also build
with W=1 and no new warnings, with UBIFS enabled and with
CONFIG_FS_ENCRYPTION=n.

Two other changes are not in the table in the commit message:

1) ceph: if the MDS sends an fscrypt_auth that ceph_crypt_get_context()
    cannot parse, it returns -ENOBUFS.  I set such a value from libcephfs:
    1 byte long in one test, an unknown cfa_version in the other.  On the
    first open(), link() and rename(), the error changes:

      open:         EPERM -> ENOBUFS
      link/rename:  EXDEV -> ENOBUFS

    The "Inconsistent encryption context" message is gone; only
    "fscrypt (ceph, inode ...): Error -105 getting encryption context"
    is left.  To be fair, a second open() of the same file already
    failed with ENOBUFS before this patch, through
    fscrypt_file_open() -> fscrypt_require_key().  Is ENOBUFS what we
    want to return to userspace for a broken context?

2) ext4: I removed the encryption xattr of a subdirectory offline with
    "debugfs -w -R 'ea_rm <ino> c'" and kept the encrypt flag. Lookup
    now fails with ENODATA instead of EPERM, and the "Inconsistent
    encryption contexts" warning is gone; only "Error -61 getting
    encryption context" is left.  The kernel-doc says the lookup/open
    check is there for "malicious offline violations".  Eric, should a
    missing context on an inode that has the encrypt flag still be
    treated as a violation?  Either way, the row "error getting
    context/policy, e.g. -ENOMEM" reads as if only transient errors
    change.

 > -EXPORT_SYMBOL(fscrypt_has_permitted_context);
 > +EXPORT_SYMBOL_GPL(fscrypt_check_permitted_context);

The export change is not mentioned in the commit message.

 > Cc: stable@vger.kernel.org

This does not apply to v6.12 or v6.18: fs/crypto/hooks.c and
fs/ext4/namei.c conflict there, even with 1/2 applied.  Together with
the errno changes above, maybe it is better without Cc: stable.  1/2
alone already fixes the ceph WARNING/EIO, and it applies to v6.12 and
v6.18 as is.

Nit: checkpatch --strict reports 6 "Alignment should match open
parenthesis" checks: fs/ceph/file.c:994,998, fs/crypto/hooks.c:118,125,
fs/ext4/namei.c:1801 and fs/f2fs/namei.c:546.

Not caused by this series, but I noticed it while testing:
ceph_atomic_open() is the only place where ceph does this check.
ceph_lookup() does not do it (ext4, f2fs and ubifs do it in lookup).
So for a directory with a mismatched or missing context, only the
first uncached open() fails.  The second open() of the same directory
succeeds, and so does stat() followed by open().  This happens without
the series, with 1/2 alone, and with both.  Regular files are still
refused by fscrypt_file_open().  That is a separate ceph issue.

Thanks,
- Xiubo

