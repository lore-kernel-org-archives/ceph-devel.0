Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796718553;
	b=vkQuQCvaoq19ip3KHNpNGf63Ctmq25bZbvfe7M3oaSf7aKOMlZLtk84F/UJd4xJfCzhS
	 drrL6eAaam2BsjxD+GoK0TOwnh++vpIE3AtcfXHEpGNfiLvhxAYfrsb41xL0KBkDn5UxQ
	 mP4WUlj9atPJiCj6/zl28iO36sB4w1KSKQr5SXbfDUtPu7Rj5QgYabjabZriiyGSkjVfY
	 o65iT+FtbQ+U7etYx1o6dkm7eOWZ4QvNH8JR8/W5Us/BdNHVBcZq/Q9UnEANb9EM69iLK
	 DFCVZ6R88RkwszRb3VnMkVus3jvIg5QdP778t7QUlWO5vLDphzJg6R5rB0bZdfigiJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718553;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=2b0hRi13OepJZRPKLJPcN9DR6/lNr92xndtQM5kFob0=;
	b=qorwBtDubigzWGmZzY8F0pG+Z9LvsKnSkRJqJbTDdVKx579B8NZFtqT/oFRRkMseHQG7
	 +erYjF0Wm1f4aQchzOlkZYUgCUCatzbZoY45oc/yFMlfr8y/3+kEyIgcp9Xslv/UkaBoN
	 4y3DwKnjRGnUjuXbsPrhBkHunt+m1n7UoJxXpby3/EL2pJ9OrZujeBXKwXCR54/wD1iU/
	 y6C30azXGLgC6du19eCBzJiMhM9NwHJnkMwIQ7UObFZqoK9MPzO/oIfm4rySvfwqmhNrE
	 8QxgmER3bA0XE7IBnuJ7hNM3wIgU0AqqfNBQTHB/j5WteeHWuBaGV6ZQyHJGkk7e1pQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6l8ZVhw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3882606A32D;
	Tue,  8 Dec 2026 08:29:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6l8ZVhw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796718552;
	b=Z7G0zla73Feb+l8B5j2Gfe5Nc8rycdOHGwDPZN86tIOjxHRnnQjw7gZkXlVyBpLLlkL+
	 vZr11gqEW0k3HAxFxyHsUSOxDuopyo5yxSixrmUBrve8hdtoG1pjnzeJJTLcLSPvBh0aM
	 ra/Mb3nqOYotn7UZJRPO56YIkQU4RApb5plWBjSvhmtgzBNrUy6JtYPt6rmQnxhAx2FyO
	 30vmyZ3UqHBTARi9Yp2OOD6LvYOSOrzY3ApsBVGBKKieYrDGxN5vWpm93I7fmOUxdmLpz
	 rgShQPYSR2pgIPqIflTmckZkF+ECA/Y0/p4dboeixwf48PF5CddgoYc2LjpKV/D7dNw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796718552;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=2b0hRi13OepJZRPKLJPcN9DR6/lNr92xndtQM5kFob0=;
	b=gP4is1LQn4eMm8cUGdfvQnRquuvbmDkHGwiBn8aKrtex0whJswVSA1FHYVuhXNPOy65I
	 93vVsPpn6yN8SeR9L9icgzrj+Cu5oi9w+AU8o18rOvOxpRg6BSD4MqaVrwr3tdE8zIkis
	 CIOK6P3ZlItcECFZScKWLQ7CWOdd0b3Q34eM2NEG64tqYHzRmJtWndRafMGbbe1gLZ43p
	 BTbzDRqkMljo8dMbjS4g/Qi/y3XlGzXEknkpx1qB7Bga7gO2B69tjVG4166RBV8FnKbkP
	 bwHJ1AYE1EBH4QXrsJYCduf6YtFnZhoynLjsNNkGKlQnlzBMOOkUgGls0NyDkq2VbRQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EEBF31F00936;
	Tue,  8 Dec 2026 08:29:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796718552;
	bh=2b0hRi13OepJZRPKLJPcN9DR6/lNr92xndtQM5kFob0=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Z6l8ZVhwMM6jtEVL+vU7RsZhuOpK55bZrmv4Rk/kjMGhf8tl4TgkcJw4S9tO8KsaB
	 1l+NgXhGTMetaS5G9TTX2fxlpnCOx3Aifv2RLtXk9QrqEl6+LDfULYtdM94BcTwsW8
	 maRXvwZHi7JZm6P7RhVTJoChLsb7BFBS+QsJ0IViY8zjkOecxsYAzMvRsBuzuzjMk0
	 ihPL6IZsp3iTrbOz2FJRpBXGQsG6D5gfu2qdrJv9XQeRjiCKmZP+NmRZCx+xKLRD2/
	 bKXOj7g7iCa/81oqBd46m13zeEV6yTOjRNq8Fqnmg9fJofacXrClCqZ4LY6a1rKcfA
	 Kt1IxQpvBbojw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6EDB851202;
	Tue,  8 Dec 2026 08:29:11 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Subject: [PATCH v2 0/4] ceph: tell the MDS when a closed file no longer
 wants Fr or Fw
Date: Tue, 08 Dec 2026 09:29:00 +0100
Message-Id: <20261208-ceph-drop-stale-wanted-v2-0-b18e1efea946@clyso.com>
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNTQ6CMBBGr0Jm7Rha/ior72FYlDJIDVLSqSgh3
 F3AA7h8yfvetwCTt8RQRgt4mixbN2wgTxGYTg93QttsDDKWuRCyQENjh413I3LQPeFbD4EaTFN
 dm5hUUkgF23j01NrPEb5VP+ZX/SAT9tpudJaD8/PxPInd+3syCYyxyBOlpMouJmuvpp/ZnY17Q
 rWu6xcG1KEhzgAAAA==
X-Change-ID: 20261127-ceph-drop-stale-wanted-44abc0e83728
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Xiubo Li <xiubo.li@clyso.com>, 
 =?utf-8?q?PATRICK_B=C3=89GOU?= <patrick.begou@univ-grenoble-alpes.fr>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796718549; l=3170;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=t1yJzENw1WkbuLCC0+5UAm4LlFvxhq6bUaf5/JkKPKk=;
 b=+pEz4p+XoeyCBp4551HEoFA5KzSZ0GkIk+YuI/L4eU0n9DqN62o0jNlw3OO8UOWhAeDmSK7IP
 aq/unzw0SqmBMjE2lOPXcx96y5FKbgEHMe4FVMZD3BuVZhw0J70Gxsv
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com

A single "tail" of a log file from one client can make the writer of
that file on another client over 1000 times slower, for as long as the
reader keeps the inode cached.  This was reported on ceph-users: a
simulation that runs in 38 s took about 15 minutes after one "tail" of
its log from the cluster front end.

After a file opened for reading is closed, we often keep the inode with
only Fr and shared caps issued.  These are all caps we retain, and since
commit fdac94fab799 ("ceph: skip updating 'wanted' caps if caps are
already issued") nothing tells the MDS that we no longer want Fr.  The
MDS counts us as a user of the file, chooses no loner, and keeps the
filelock in MIX; the writer has no Fb and every write() goes to the
OSDs synchronously.  Nothing in MIX revokes our Fr, so it never ends
until the inode is dropped.

Patch 3 sends the cap message when the MDS still has Fr or a write
cap in the 'wanted' mask of a regular file we no longer want and whose
Fc we don't hold.  Patch 4 checks such a closed file at
caps_wanted_delay_min, like a closed file holding write caps, instead
of at caps_wanted_delay_max.  The writer is back to full speed 60 s
after the "tail" with patch 3, and about 10 s after it with both.

Patches 1 and 2 fix two older problems that patch 3 makes easier to
hit, found by Alex in review of v1: an older cap message lowering
'wanted' could override a newer one queued before it, and a cap
message that failed to allocate was never sent again.

The same bug is in libcephfs; its fix and a qa test that fails on both
clients without the fixes are in a ceph pull request.

Link: https://tracker.ceph.com/issues/83627
---
Changes in v2:
- New patch 1: queue the cap messages of an inode one at a time and
  send the latest 'wanted', so an older message no longer overrides a
  newer one; hold a session reference while sending (Alex).
- New patch 2: force a cap message after failing to allocate one, as
  the requeued check found nothing to send, and run that check at the
  next run of the delayed work instead of after 60 s (Alex).
- Patch 3: skip caps holding Fc; the revoke of Fc tells the MDS what
  we want, and reading 2000 files cold no longer sends 2000 more cap
  messages.  Move the test into mds_wants_unused_file_caps().
- Patch 4: queue the early check only for the files patch 3 sends a
  message for, using the same helper.
- Link to v1: https://patch.msgid.link/20261127-ceph-drop-stale-wanted-v1-0-763882859c5f@clyso.com

---
Xiubo Li (4):
      ceph: don't let an older cap message lower 'wanted' after a newer one
      ceph: send a cap message again after failing to allocate one
      ceph: tell the MDS when a closed file no longer wants Fr or Fw
      ceph: check the caps of a closed file the MDS thinks we read sooner

 fs/ceph/caps.c  | 90 +++++++++++++++++++++++++++++++++++++++++++++++++++++----
 fs/ceph/super.h |  8 +++--
 2 files changed, 90 insertions(+), 8 deletions(-)
---
base-commit: 3f90412e989cb381d4bf96260468f5c7b2d08655
change-id: 20261127-ceph-drop-stale-wanted-44abc0e83728

Best regards,
--  
Xiubo Li <xiubo.li@clyso.com>


