Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702291;
	b=TIpcTPvpiNBKBKTl+iltuds8HJRatfAl+q8zxvHWtCabyrtUv/xmvLS9VjXUSvRRSmg9
	 bIYtj7hT/kmVlRFHaPfa0olUpKQEd32k4MQIzCj18XlJXOCMXJm1o393VCyzGgJVHwh07
	 NhHhAekmFopzy0D7bm/PLeXBib+Nwuf/YvEOGwFR566Ht8CZ1tHnRiyqMAzKiIOBs+DbT
	 bBcF3cTO/n7aYmjL426kPhAE8z2l0FP6bW/2EtuPCQAKCiQdXfxSPwFhWAYbiN/926VQB
	 rqH/Eq5aOHEp9mEOG6y+25cFYzPt61VP4I73M9al3q6zzStFP4sDYPbdprbn+tLUnWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hz4AaG5ZJXibaI4oTaJeK42bXabvUVRwDVY25NpYS10=;
	b=vhNAxWtMqoU0Mm84U314bRte2I9PWQP4VX0QATuGCSaVeBeKK7ENUFFRpMiQ6V6Ec8tB
	 IvtN+G1/AiZz8qvPvKoJQW1OC06sFPzgm/6zCPkmXbzgSUfXdLyJwAibsaWXvo8oulUdi
	 r7RmOQCWLEPe5hvCPSoB1UpTyVscBCKrOqQuMNZrvG7ksSfUNgMTYMZqLoN+3QsE35FWD
	 kRRkALcf/igz8cgvsqVLPEv50XuvgFPOCaRInYLj0MT4OezlOFQxMXw4vReSnylMJgE3W
	 RQ7vP921Mc29xlOgB5Yiw91G7xQtTgX36w7ux5XGnXA+qDV+R4JInDI9x08dJ2fU5Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DN28ZViS;
	arc=none smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D10B606A336
	for <ceph-devel@vger.kernel.org>; Sat, 19 Dec 2026 17:44:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D10B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DN28ZViS
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3b0310a1be0so30716681fa.0
        for <ceph-devel@vger.kernel.org>; Sat, 19 Dec 2026 09:44:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797702289; x=1798307089; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hz4AaG5ZJXibaI4oTaJeK42bXabvUVRwDVY25NpYS10=;
        b=DN28ZViSP8QXJwKV9aF0sCH1EQ5vFcIY8yQulYrCgG7Mqkj+yqbDnPN42cOnXrn+l6
         lQZfLQwSK9debwGCtX+3APWY2Emzg/idB5/aDpjG5OlJPUQLk2/Bvc03PXXl8ajsz6sk
         e6cWotCOhNLoPb9SvFyPOTdzIPvmL6npcjlA2PBm8XS8UwVjMd1JJ7nBMhLNsJbekozx
         jS56kuZgDiT3+q8Y3gw0thJJ/LgG0IbPPceX7/b15hk3Z36Zw7hfDZT54NzGuHQjRHVI
         I4Eh3Y5/anlILDCVB7NsbookGHwUAKyVs+ppDo935/gm5RnifdLhnW50ttgWkg5CcWOo
         SwIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702289; x=1798307089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hz4AaG5ZJXibaI4oTaJeK42bXabvUVRwDVY25NpYS10=;
        b=ytGJpQEUrDfuxv34W/mtfi9oDMXu173yKQVvsGJ3SFfWrXcl6xo/j4rjs/eQYtucpf
         qDIoXPjBO1bNeSSwjD69xfn+JE12dbto3GdBlFMnBmoXts391EWVoBWkhuy/PwTsxgY1
         tCje0ErDI4yutTamnXhUveR89qkn6ADQDQlr13zMgRjPI6LZ54/h4XU2Y6bje56OUx+S
         EDThd1Al2IoBJD3bS8F5CTmyiZZE+k8xWSb9gWneJ6rEQbrpOjeSpg+cFLi38B/BjDD2
         PLCXjZyUwTybq8R2aSL4GytAsSFtGSh18f7WXVRKZeh76flh1+MPMjEvIWUnVtJKPrlF
         oMdQ==
X-Gm-Message-State: AB4q+uG/FCNWNPMfNfImUdpUISZUtneY9a6/yK061nVOth0lbev0+rBj
	/r4DfYRN257WokxYv8MwRqA8k5r5G5+j6xut8v4Xxq6ciegJJdNr9SJ1
X-Gm-Gg: AZFdTZep1JJqFXg5KO8YCBefBSnxP3KiitMcpODNeWfjv2ZMBnDwsjRZH91Vmvp3okr
	eMQf2DmSQCatksehy4OvXfoz2hr7CLIIGfvguCqVzm1ofcXrgfwsJnzvKISArd+WIJTOOKWUQYi
	1nSKEUvi4ioPCY4vZcNg1kxdZIx8RbZu8xRpJNy+shGDAQYxTMivrRC5OAVP1zdFxBA2pIuvHGT
	jU4DxFHMANjsl6pB+tJG3V9XNYLQ9h9/TzUH02bJsiUgJ3lYEjUpfArzspyD7w6puH+XaWgCZAl
	1N+AQPc3+9EynNKABBvvmmWL3PJs28CKkQ785vo5U9iwet+gtHu6xQuphhE+hQ4/DrrxgxjWDtQ
	klWu0Lnu84be+9/TCjHE25JCB1MCMvghX7tpaCj0JwK7/WcJ4eTag15tjsS+8xHBwpSwhjaBjfm
	lOPGS7ZYc+M0IMidiDuRliEymwquK7SgUtlRX/x1xi0Jhf/eaoF08/KHRkeidl4G4L1Q/JOXWfu
	q0sZ5bGcwhbB7Jw52HWtk2Ja4ElNMURFzc5HbuBLuCSrjha06H7H1dB+SLTDQA0whhY/T23gFQA
	UY1Ij7j2Qyu6xVp50efiZUbFMGtrEQGBqHcXkAjF+le3YLU=
X-Received: by 2002:a05:651c:a0c2:20b0:3b0:cab:5379 with SMTP id 38308e7fff4ca-3be733d1090mr2897071fa.17.1797702288449;
        Sat, 19 Dec 2026 09:44:48 -0800 (PST)
Received: from linux.. ([37.152.182.117])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b753c28sm6340071fa.28.2026.12.19.09.44.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:44:48 -0800 (PST)
From: Ali Doosti <01alidoosti@gmail.com>
To: idryomov@gmail.com,
	dongsheng.yang@linux.dev
Cc: ceph-devel@vger.kernel.org,
	linux-block@vger.kernel.org,
	stable@vger.kernel.org,
	Ali Doosti <01alidoosti@gmail.com>
Subject: [PATCH 1/2] rbd: validate NotifyMessage before decoding notify_op and client id
Date: Sat, 19 Dec 2026 17:40:31 +0000
Message-Id: <20261219174032.61962-2-01alidoosti@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261219174032.61962-1-01alidoosti@gmail.com>
References: <20261219174032.61962-1-01alidoosti@gmail.com>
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

rbd_watch_cb() starts decoding the notify payload with
ceph_start_decoding() and then reads the notify op, as well as the
16-byte client id for v2+ messages in rbd_handle_acquired_lock(),
rbd_handle_released_lock() and rbd_handle_request_lock(), without
consulting struct_len.

ceph_start_decoding() guarantees only that struct_len bytes are
available, so a truncated NotifyMessage -- say a 6-byte payload with
struct_len set to 0 -- makes rbd_watch_cb() read up to 4 bytes and
the lock notify handlers up to 16 bytes past the end of the validated
data.  When the payload happens to end at the end of the message
front, this is a read past the front allocation.

Check struct_len before decoding, as the other ceph_start_decoding()
users already do.

Fixes: ed95b21a4b0a ("rbd: support for exclusive-lock feature")
Cc: stable@vger.kernel.org
Signed-off-by: Ali Doosti <01alidoosti@gmail.com>
---
 drivers/block/rbd.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/block/rbd.c b/drivers/block/rbd.c
index 54892ea50548..5c0be4eb9e78 100644
--- a/drivers/block/rbd.c
+++ b/drivers/block/rbd.c
@@ -4440,6 +4440,18 @@ static void rbd_watch_cb(void *arg, u64 notify_id, u64 cookie,
 			return;
 		}
 
+		/*
+		 * struct_v 1 carries just the notify op, while struct_v 2+
+		 * also carries the client id.
+		 */
+		if (len < sizeof(notify_op) ||
+		    (struct_v >= 2 &&
+		     len < sizeof(notify_op) + 2 * sizeof(u64))) {
+			rbd_warn(rbd_dev, "malformed NotifyMessage: v%u len %u",
+				 struct_v, len);
+			return;
+		}
+
 		notify_op = ceph_decode_32(&p);
 	} else {
 		/* legacy notification for header updates */
-- 
2.34.1

