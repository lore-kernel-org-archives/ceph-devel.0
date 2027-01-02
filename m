Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798867243;
	b=1DWuqEK2SxOkysqneSdVkeGu1gZKjk6drXCCUIvJ4xNphOnnswQlvR8JpBKoggIR/8oW
	 LpG2VzGg8ZrXUSCsCONEuf3UPgISewPA8lT9cVx+te+p36Hv9hVQisYfBHlJNX+6s8mNI
	 FIPeBgeGj8jOUR1utWTS2lQ/80OuHkv11Nf+ZykkgeJZkljUzjWGKH71XZnOHG0OrXwz5
	 4YTS8wR8A5P8eTEty32ZveGVD5OVHSVy7GJqCzWfUpRHfsH7zKnCrou7rknu0Pp4qr0s+
	 ccAKZn7D68P06kTBsmaK6MZWNP7xYO4ZQM7sY0b/bddpV7k24MTBp5WPE2IcV71ovKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798867243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=yxXDO5cmLbkEy3/YongyNeREV+rEOiSJf/wpoG5dXWg=;
	b=p89JNOyUamCNAYo2pjnqsSH20N05A/O/P0huYZYRgSKnI1DxLGwYRgcWNvpQngHNaWPa
	 OvApctMfzjcDcIMADT7Ev9y+jX8emAz1Pxlpb3bGPpIb41BKSIip+nxYGDq+N0dVsLaSL
	 +k2rT5pbuaqBIqTCBMH3Ajn+1xjTTYSlqtMB6MRc2xsqinYAnfo8NugljeEjj7QhJxEo2
	 3NeNhdyAUltWThYkbF2JKdQfrDcdO4YcxPMbaoJzJ4OAXt9DRkt9VlwiPhVhVPz7pqMBp
	 AyaDlvaLCRmKv6P4yVsB93z2BxFVx2Y05IiGyRBWdi3GWmF36jA8Ws+zeDiy4sNob2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=OnnhxxU3;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6814A606A684
	for <ceph-devel@vger.kernel.org>; Sat,  2 Jan 2027 05:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6814A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=OnnhxxU3
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f21e863430so347157f8f.2
        for <ceph-devel@vger.kernel.org>; Fri, 01 Jan 2027 21:20:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798867241; x=1799472041; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yxXDO5cmLbkEy3/YongyNeREV+rEOiSJf/wpoG5dXWg=;
        b=OnnhxxU3tA+B+WhQCc5ozZ5IhXdlCR49JVVRkldKyS8NSj6N8GElgFY0DpYJ5cPVT6
         WvLchgvM14GT4H47rTeljDjugR/lFZhXOO+5O2VIx2vT3Wo4AuHmgEvuaCLfKl0m6Sk2
         FOmuiwTmKoV+xPUSsz8a/UxwMUvBqYge6/QGsEIEROXkNxbo7lt1zQNHl+1VsC0n875G
         Nt5r3BPX5B2Gw5Im5qa1PF3XIwPD2SU3Hcx8BjVX3hz5Uh+KLKQNaaF/ApwImBoK8aFt
         AWL+8ntcvOkyM1sRzYx53jWgni+aG+ZYdaqEdeLMfTP/9lD3QZUMDsRu6lGb7r845F5Z
         NiBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798867241; x=1799472041;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yxXDO5cmLbkEy3/YongyNeREV+rEOiSJf/wpoG5dXWg=;
        b=OoUU/bOMYvMU/TLxvvZ175WhEs3baZFoOrRlX9DWtRipqMkF/X8LbcOKGe/RAKi1I0
         3WQ1lt8UaAxsqBso7piwQvGZe6ZJC5Y8V2ZKfjqBRsXlkdZtw9+LeCZFrqKkMUbiYoCt
         1SavRofdbPGW9wDp2/nBQtZUQ2mDYDl/4w1EM/YHybAxqWiMAEnMmkoAvd3K2413Oil2
         2An9AtBUlSBC47DrKYTye/JtCp+6luHSWHyqcZA/TJ959DHUqA4dw22PJipZ27n/wQ5C
         YNoQHOxORTW4mfxMLbj01c/+xeWjyx+GVXyFMoKbeTZnAIgRBpcdLWYI3BYRO8RJTOIw
         putg==
X-Forwarded-Encrypted: i=1; AL+hErE4wG+SLCapvnfx+qnEwK30i5Iq3XpQz4RzQgninfPEYtsE+CyAVIrWPGmfsiVs9aEzlxp3ACI1pzpS@vger.kernel.org
X-Gm-Message-State: AB4q+uEPNiOfMMeUHZy25nLVq/M9MiPeE4CQLgqWd8zHJao2GUDmk++j
	Nisn2zRm0MFu/1DTKP4v+Pe3QDl2VrdjusOqpzryR412EYNJt1vIlWxacJ43HLZ8VPA=
X-Gm-Gg: AZFdTZdWqtYaw6AbNfqSIPJfBRYOKknjnOZj5H+oZVmB5SmA66glA+UwcGZ3I5f9gYn
	YV+bVGlBm2X6LmaI3houp3XaKkjizg04P3Of+d83uTKZCtEEyglgvcdCA0D9QmbyDBcDaMixHHP
	c5b7LrgWqltzPWfnuSUtrS+jfl+JrNE8nf5OXlIwFdaMbry2CBZRMJ7hFPkCImF7gGwaKaUJz3e
	CeH0bX/k1Y/gS5hA32A2MfXl3thDnvw7o3sihmrf+38+eJLRLAvNBANDHYKDt73JQ8P0jUI9lku
	pYcfZzJOs0ASZBdE5pS+wdf7LSu1U7yI1yU7zxE+7gYzEOSuf3qFYed7tXfJaVrj9lzEx9LY7RT
	Xi2s9xG6EdV6aL0fF6xfHzUjqEkfdrjlV0Z0IPgvJUhjex9xa90ShpGRhFAUzqUZxgPK1BVYLkm
	jHuGVzm/STPhDf8yQvN7Up9xEgiJ99FqYl4JfW6GJCAPJE/nA06AUUZPCq6g6a/P8z/cKtQC70K
	QGCaR5n8Qywj1A7+nicX2Mqy0dqhj1yvsFPnOwknOeLgcmSKkrju7MUKaHmogfx+Kslxdw2sGnE
	SNqUducGTSReozNnsgGo+crTZ1ZNh6VuSZoEyoUIY05EatOqXU2hNsheWrcZGV+19SkxFSz4cNw
	JFf8y
X-Received: by 2002:a05:6000:420e:b0:4f1:5673:9c13 with SMTP id ffacd0b85a97d-4f16c2ca792mr27660098f8f.17.1798867240824;
        Fri, 01 Jan 2027 21:20:40 -0800 (PST)
Received: from [0.0.0.0] ([2a01:4f8:c0c:e703::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm77910294f8f.27.2027.01.01.21.20.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 21:20:40 -0800 (PST)
Message-ID: <1baadfe2-56a8-48aa-98f0-2eda052d4e1d@clyso.com>
Date: Sat, 2 Jan 2027 06:20:33 +0100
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
Subject: Re: [PATCH v4 13/30] libceph: keep the migration watermarks of
 redirected requests
To: aainscow@uk.ibm.com, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 Alejandro Pacheco <ale@alepacheco.dev>,
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org
References: <20270101-libceph-ec-direct-reads-pool-migration-v4-0-21712ffd582b@uk.ibm.com>
 <20270101-libceph-ec-direct-reads-pool-migration-v4-13-21712ffd582b@uk.ibm.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20270101-libceph-ec-direct-reads-pool-migration-v4-13-21712ffd582b@uk.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Fri, Jan 01, 2027 at 06:19:40PM +0000, Alex Ainscow wrote:
 > +		if (req->r_tid != tid &&
 > +		    ((mw && hoid_compare_wm(&hoid, mw->wm) < 0) ||
 > +		     hoid_compare_wm(&hoid, wm) >= 0))
 > +			continue;
 > +
 > +		dout("%s req %p tid %llu resend\n", __func__, req, req->r_tid);
 > +		if (req->r_tid == tid)
 > +			req->r_t.ask_pool = 0;	/* the source's answer */
 > +		cancel_map_check(req);
 > +		unlink_request(osd, req);
 > +		insert_request(resend, req);

Hi Alex,

There is one more case in which a write that the source has applied is
applied again in the target: the connection to the OSD is lost in the
middle of a migration, with no new osdmap.  ->ask_pool is only set for a
new osdmap, so nothing marks the write here.

After the reconnect the client resends its requests in tid order.  If
the first one is a read of an object that has migrated, the source
redirects it, and this loop moves every other request below the new
watermark to the target, also a write that was resent to the source just
before and whose answer is still on its way.  The target doesn't know a
DELETE that the source applied before the object was copied, so it
applies it again.

I tested it with debug code in libceph that drops the replies of one
read and one DELETE (a blkdiscard of a whole object of an rbd image) and
holds new osdmaps back from the client.  The migration is stopped half
way, past both objects, another client writes the deleted object again,
and then the connection is killed with "ss -K":

   send tid 93 ..0b read pool 7 osd0 e67 attempt 1 ask 0
   send tid 114 ..02 delete pool 7 osd0 e67 attempt 1 ask 0
   reply tid 93 ..0b result -2 attempt 1 redirect 1
   send tid 93 ..0b read pool 8 osd2 e67 attempt 2 ask 0
   send tid 114 ..02 delete pool 8 osd2 e67 attempt 2 ask 0
   reply tid 114 ..02 result 0 attempt 2

Pool 7 is the source, 8 the target.  The object that the other client
wrote is gone, in 3 of 3 runs.  v3 has the same problem, 3 of 3 runs
too; I missed it there.

Having such a write ask the source first fixes it, 4 of 4 runs:

@@ collect_migrated_requests()
  		if (req->r_tid == tid)
  			req->r_t.ask_pool = 0;	/* the source's answer */
+		else if ((req->r_flags & CEPH_OSD_FLAG_WRITE) &&
+			 !req->r_linger && req->r_attempts > 1 &&
+			 !req->r_t.ask_pool) {
+			/* resent in this epoch: it may have been applied */
+			req->r_t.ask_pool = pgid->pool;
+			req->r_osdc->asks_source = true;
+		}

@@ handle_migration_redirect()
  		erase_request(&resend, req);
+		/* not ahead of an earlier write that asks the source */
+		if (req->r_tid != tid && !req->r_linger)
+			follow_earlier_write(osdc, &req->r_t);
  		__submit_request(req, true);

The DELETE then goes to the source again, which answers it as a
duplicate:

   send tid 114 ..05 delete pool 10 osd3 e84 attempt 2 ask 10
   reply tid 114 ..05 result 0 attempt 2

With that change I also ran the cases in which the reply of a DELETE is
lost and the client gets new osdmaps (7 of 7 pass), fio with crc32c
verification on a krbd image while its EC 2+1 data pool keeps migrating,
fio on EC 2+1 and 4+2 pools, O_DIRECT reads against full-stripe writes,
and CephFS with and without sparseread: no bad data and no KASAN report.


Thanks,
Xiubo
