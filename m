Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798207851;
	b=Kc01m7TDv5szi8BFIe9oTxx2TSk7Ats7myPeGZwd1DM68vm2eHZUVcwlIO0z/eTn0OVl
	 yd4pNNIBfvxEQtt00+Q69B7sQnGucKm2eN5YLuvJg+KrANgZS0JJQ2N3+km0XjWUopfVK
	 k/v+B4WyREvBluJ25EHP7IRf6UyoIvXp2SbIGlsm6DKNrkKejvWEn9+ocT8DjHQMc9gBP
	 wCNUs5mouFgVuJnxyjy1WrKaS2kFYlcy2uOzkxuo0vcVlL9X/3SzlZh7WDtQRW6o/mLKp
	 CP0qMFe701AJ59JOlI0kovCYjctfGkloW2bDxJr10bxbiXx67P1bEqEsG/HgtbSTWtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798207851;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=hglSeF5T3aa3lahDD8NEHDNjelH0tDbeyNQzCVuSBoY=;
	b=tBIaKSw2HXR/7GH86tLopasbs2N/W8FwHeKZjw093pYRISXEARpl30VO6R1k1lH+LJrH
	 J0B+AIAwax2hk4w7oIAQ2+/GbE+wOOT15XF2bWYu5iK6yBTwIa0Gruw5oXjQhzJkuvXAz
	 5NVJLTD5kxq8ByWFETtXeVkSeT5TDGa+7RdbO85n3oe8b04kgAjwZCdOoPWEVNkDc3aYs
	 Ykre6pZUnrUHA+iBKFXNy+skN+fD2QyuyAUgLFttoTKG1dlp1D8hIhhrDy5MjlZzhUODc
	 yYqb4GPrRQ61yw4eMaf6QpN+oqynizmR2DaGb0izSz8s5ERZknvigX6OjDP1qmoInzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=Co4NkMGB;
	arc=none smtp.remote-ip=212.227.17.12
Received: from mout.web.de (mout.web.de [212.227.17.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4812C606A31A
	for <ceph-devel@vger.kernel.org>; Fri, 25 Dec 2026 14:10:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4812C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=Co4NkMGB
DKIM2-Signature:  i=1; m=1; t=1798207848;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGNlcGgtZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==;
 d=web.de;
 s=s29768273:rsa-sha256:fzdMQbCXwol69wTfRd10cH2dy57h
   0Bk7VPK4/3XAnPtsXok/LhpAckIIdCWyPOkcG9ujFviA6oIlxv3tPEuhd28A5Oxfg2vy/j89fnN
   /tFHAUlqrAhAn6TezxVF4A3qSU0yUzR6RiS84VEuqzVCr4t3lUC6VtixdSoqgpHGRgaSBt5J2Eu
   ImiClBEhD6UiHzuSgL0TcqaT5TBpmcTItE56PTHNf+Op3mMtQMRFH792cTymUv1E6hPZEa7OU37
   /mcrIL34WOZsvRSnukFxMkKb2xA3L//gP5bIMirBkTYyAX6jFAoucqw71IfoU8QW/ilYt6kCp9E
   qIS3plBVmRRhbQ==;
Message-Instance:  m=1;
 h=sha256:
   oKNYYcpsqM59zodgSXqdjsrNkUlimyQpxgIC5IheFXo=:
   B5bMERybyP0S3A+55JzWWgFgHahTkw6772NNigQet2w=,
  sha512:
   McoS7hQAcZu3Q3MPLTaO+AxJOlgM0W3saY9d1u3ZzByrWa+t62/ANr8qdG/3QnYFqXLP4NoH2ZKT4Y9SXN+1og==:
   5vjNznQV/cPFU4CG493ijlH+HzqFzs3+U54YnB8wfNIMnyxnbuxK6ycJGhs5cLZ17SnLk2qPmwacGM33kbcFWw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798207820; x=1798812620; i=markus.elfring@web.de;
	bh=hglSeF5T3aa3lahDD8NEHDNjelH0tDbeyNQzCVuSBoY=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=Co4NkMGBCr+rxMXBCAO2D/GrYQAESZqxXw/uXkXB/SHXCesvWmVT4ettcgZ33ax8
	 RKjJYWjrw9sEkxA/oVW9t6sk2hdWGeMGpmr3jo1pThE50bNI3Dgchnh5ZV50MMk9d
	 FnFV/5fW8rx0Q/EC6dqI7eBziCwLzls10P/du4qR7GvN/b5Kv2chvhZX7T6rEPzpC
	 srVyL881FzHpaZ6o1ofZc1sZz6Mxm+z9oRZlvIy2rWDoJhdrNoJ0hAk395tLyO0Rc
	 +Ojra9082QQAlUO0+uKJeO2ExyE8L1qxAyIs1pXj1ThVYP3LEqJt+I+BdPvE7LeD4
	 /7zAvRxCin5cR8IrxA==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MAcpW-1xW3Ns0FnE-00DJeC; Fri, 25
 Dec 2026 15:10:20 +0100
Message-ID: <473962f2-2ce4-4fc2-9487-55206e9d8edc@web.de>
Date: Fri, 25 Dec 2026 15:10:07 +0100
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
To: Xiubo Li <xiubo.li@clyso.com>, ceph-devel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, netfs@lists.linux.dev,
 Christian Brauner <brauner@kernel.org>, David Howells <dhowells@redhat.com>,
 Paulo Alcantara <pc@manguebit.org>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org
References: <20261225-cachefiles-state-v1-6-583240f65562@clyso.com>
Subject: Re: [PATCH 06/11] cachefiles: record on disk that the backing file
 got a hole
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261225-cachefiles-state-v1-6-583240f65562@clyso.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:qAY7YAcXviF7MQVqKHDPq4Sep7WmlrfcugXAb25fhFizVdR+3EY
 6LYhoYBdweeCJuYUOEkGwJFKtXhClKHR7ICnV/AJe+FPazp7UXIf52Z3tlafP1K/7NYA+j4
 mglg6epxR6Hv3WbQZoeD9N9Lt9llJb0x1l4AJrFyTMNzU7pAw0mvi58G9vZ7iiU0HYU3fxX
 meBbRFeO3cMlYh/87zJEA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:H5Yd4a8Ping=;ls1slqYbhx2jnbKkpRvAsZLO2YH
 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
 pyAbLhV+22YIWrZHQtlUmaUJ

=E2=80=A6
> +++ b/fs/cachefiles/xattr.c
=E2=80=A6
> @@ -264,14 +265,20 @@ void cachefiles_prepare_to_write(struct fscache_co=
okie *cookie)
=E2=80=A6
>  	_enter("c=3D%08x", object->cookie->debug_id);
> =20
> +	/* Don't let cachefiles_note_hole() replace the marker. */
> +	nofs_flags =3D memalloc_nofs_save();
> +	mutex_lock(&object->size_lock);
>  	if (!test_bit(CACHEFILES_OBJECT_USING_TMPFILE, &object->flags)) {
=E2=80=A6
>  	}
> +	mutex_unlock(&object->size_lock);
> +	memalloc_nofs_restore(nofs_flags);
> +}
=E2=80=A6

Would you become interested to apply a macro call like =E2=80=9Cscoped_gua=
rd(mutex, &object->size_lock)=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4/source/include/linux/mutex.h#L253

Regards,
Markus
