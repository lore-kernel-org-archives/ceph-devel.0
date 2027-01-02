Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798878309;
	b=iEvoqU8sZOWNBXfPoZAHcfec1S6siPN9OdGAa2dCUOn7CpReoJliB+wfutwFlbRBWpcK
	 IyQ2eQgy0yV02vL2b+8abmNzXQA2TH0ohs86C9wT7//OE1E3DfXWaL3eAtEeJpvFZPXc/
	 utLG68Q7Yi1nJtSk+J4OghhxbdHbGqhnFuIm7lZr70lFQz77vbKmerZ0dmEvnD3IzOZc0
	 3Eu/uVx0EWQFQgUQaIfrhjMI4KZV30q7HGBvOlYwkANd03SlY+MojnX+4xDpfTnyIbY4a
	 rE6YILgzNlim51onn5E3lfQHhlQx+k17THLTAK7/jNrrDW6XFAUlCHcsypi6xNNG40Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798878309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QNG0m0G48fIQIxQ83MUG1FCR0qymupgCNfolJfy0UtY=;
	b=N6ddvXA4JOrLQx0pj8PQlV63B/b8dV+Cez+TBh7+vTE9CFVH80oloGh8AGzTQI9raznu
	 VSn6j6brdBww00P7hvFW0QGjl20WRSd7sE2EnhHungy+kIIIlel785rPp1LBhyfiliUGY
	 Q4og5+a1/i00hYMx4HOOCyBsGa/MnMeHkJl9i33mJvTFrzKFj4LRwP45IWRIgzt94Tk8c
	 j8KfmV7PcUwgvBg8Mo2Vz8SuQGjKiGD10/P3SGbhxXeIewHeTO6vCB5QviobZtkdSSX5/
	 LlBgrcAvWlJi9H14FAJrK2L8LmQaX16OBXtFXKTn7rVTqXDkidVvHnAWMFgsuyXcW9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pcmcwRBC;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13C93606A683
	for <ceph-devel@vger.kernel.org>; Sat,  2 Jan 2027 08:25:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13C93606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pcmcwRBC
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e9cec84da4so6285293b3a.3
        for <ceph-devel@vger.kernel.org>; Sat, 02 Jan 2027 00:25:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798878308; x=1799483108; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QNG0m0G48fIQIxQ83MUG1FCR0qymupgCNfolJfy0UtY=;
        b=pcmcwRBCo01gwQoxJiw1erQUK0GkS083Fp5DXqJM1W6tUd3+Vz1XQAkc2bYqIbHwSF
         1kFy9l6b3vAaogNpXs+Yb5ZlUw/sqo5gAb+6Qz6X0iTQlzkTuzd4G0eKFSzfOadMpjw9
         yUTbaGlOxh4CXQddwUCHfkJl1OY2AGLniAuz+dPuG1+TqcHjfLVN8/WjP1hxkNsA0+EF
         UvUNSAl45HRxEpXjLL6Y52w5VBHEoMjnSsno5eIbS0bQ7lB4pAr+gqyhJDeyCa41O8Gp
         +xZ4i9OcwKsygPRJDqIV8yKCpp5Ik3IBSo/XUYlw/zUJ2U1ljOL8AUctO1a2nlMgzqDb
         4Skw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798878308; x=1799483108;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QNG0m0G48fIQIxQ83MUG1FCR0qymupgCNfolJfy0UtY=;
        b=rY3D63RiVwc4nTzw3ba+5BQqYaispzgdl3VvfivW78FTTF+dVFCRjAZ9DZ4+co6lax
         zanHwOvmTQx8YToQtHgD81+f6y4osSUVzYbxW00+KDEtsATbItGXAVUNQ7nxsRS2iB0j
         9fEFEwTY7m77C1H0IhY/DI/K6USUCllWTAE9jBemu1O1G7muQpm0zRXzfkzpLOzgSCJS
         69ufE4/oClYQaw4ECkLAoJJXc7JVYFhrUMLYIZ+Bz+Ggfd75XMOv18oYxovfCKEVs/OQ
         742AfFc7da0Ne5X0+DwoUn1z+YmZ9unqyW2jKWz+Vb60IA/qYguuk/83bJXso4IWl96b
         2U6g==
X-Forwarded-Encrypted: i=1; AL+hErEDfr2t7cKYTWieNcDrsXQSfRFvVBnqt40l53dtyzBfZtfLlihQkslfD4mGNhNsrWQZnyojREdOGhUC@vger.kernel.org
X-Gm-Message-State: AB4q+uGw2wbdTmDirTXjqCA1n5w8N9cC/XML2sbEVS9tH8YjISxhFf5O
	VlzY5RJX/Qptrkoec65J0OakUrkJRTSNc+KK9WaWI3I5TEHtxtc2rHYC
X-Gm-Gg: AZFdTZf8UrphxbhhFxaTMsMa1//UTtMN2kYRXFg3cyMx/kFb74WX1o/JhmIAKYlsad+
	gKexNDxbwddybnLP9PRvwiglkBA6L9J1235yluBPkh9D3mWA2823T6C3z3G6JqOKFLCEkulkeXf
	auWD/CdN1yil6x9grbXjeZc9A4+ILerP0Q3jf304GYTbJ1gg72429fVwYvsaOlFoCNXd1oWvwDh
	0cfmz9auyhnoLJ5GH9+sy0Ql6rDWUDHDZdekSdv//huePrUPuuGPhULXADWVNzxXHQAz272f1Lx
	MVJzmfU42L9JO+PLqLRYLm5lF6f0ed436Q6CujHezNskqu/Di2+x9icdQkF9Udn8YgHX/PnGDtF
	5SYIksd/XOmLcuSB+qGfznFjMlef1r0O52oVuBq8yTIdvD0BhNMB6RwTw5M79pF1egxBOYDdYFX
	6hoCcAWEDWutxqqNqoRJijrNYc080+k20WJ5prF9V621qRmGQ6GQxs8vRgMfNSbCzwh0kkL7uBq
	VNYQsmFq3nZiPEt8TxF21u+MFzbFUVEe4n1B+ak46w0Z23A+Y1tkNfLafT2uhutw78i0/7dYw1f
	SbPwX9S1OTJTTaDfaSb5eHRVTY+n74Qcjk4xNdOKqtXBuoJ60B3zkKlvSqz5quOP0+p9b5sNRLY
	=
X-Received: by 2002:a17:90b:3849:b0:3b9:582d:f5a7 with SMTP id 98e67ed59e1d1-3bbbb440e35mr30009045a91.17.1798878308224;
        Sat, 02 Jan 2027 00:25:08 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba839b713sm36435433a91.4.2027.01.02.00.25.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 00:25:07 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ceph: zero the holes that a partial write to an encrypted file reads
Date: Sat,  2 Jan 2027 16:25:03 +0800
Message-ID: <20270102082503.3931785-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20270102-ceph-fscrypt-rmw-hole-v1-1-2b4dcb7ba25d@clyso.com>
References: <20270102-ceph-fscrypt-rmw-hole-v1-1-2b4dcb7ba25d@clyso.com>
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Xiubo,

The patch itself looks right and fixes the hole-handling cases cleanly.
I also tested it on ceph-client testing (bdf85c3de6e2) against Ceph
Pacific 16.2.15 (with both -o nopagecache and O_DIRECT on a
test_dummy_encryption mount, init_on_alloc=0), and all the hole-block
corruption cases in the first object pass with it.

Reviewed-by: Zong Cao <zong.carry@gmail.com>

Two notes from reviewing and testing the surrounding RMW code in
ceph_sync_write():

1. Just above this hunk, when first && last, the second sparse-read op
   is initialized with the file offset last_pos and raw ci->i_truncate_size
   instead of object-relative values:

     osd_req_op_extent_init(req, 1, CEPH_OSD_OP_SPARSE_READ,
                            last_pos, CEPH_FSCRYPT_BLOCK_SIZE,
                            ci->i_truncate_size, ci->i_truncate_seq);

   In object 0 last_pos equals the object offset, so writes near the
   start of the file pass.  In object 1+ (e.g. a 3000-byte write at
   0x600000 + 3000 across two crypto blocks with 4 MiB objects),
   r_ops[1] sends an offset past the end of the object (kprobe shows
   0x601000 instead of 0x201000).  The OSD replies with an empty extent
   map, so with this patch alone the untouched tail of the last block is
   silently zeroed (instead of corrupted with garbage).

   Because write_len is clamped to a single stripe unit of one object,
   using req->r_ops[0].extent.offset + (last_pos - first_pos) and
   req->r_ops[0].extent.truncate_size fixes this across all objects
   (0/19 failures when combined with this patch).  I can send that as a
   separate follow-up patch if that works for you.

2. Minor optional nit in ceph_fscrypt_rmw_block(): checking
   op->extent.sparse_ext[0].off != op->extent.offset ||
   op->extent.sparse_ext[0].len != CEPH_FSCRYPT_BLOCK_SIZE (rather than
   only ceph_sparse_ext_map_end(op) != CEPH_FSCRYPT_BLOCK_SIZE) would
   also catch an unaligned single extent ending at CEPH_FSCRYPT_BLOCK_SIZE,
   matching the alignment check in ceph_fscrypt_decrypt_extents().

Thanks,
Zong
