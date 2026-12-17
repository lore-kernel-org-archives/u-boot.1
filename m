Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9606606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 22:19:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cuVtZXPD;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=QW7GZwhL
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0B62B82257;
	Thu, 17 Dec 2026 22:19:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 57v26e0Tntl9; Thu, 17 Dec 2026 22:19:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F312282250
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797545975;
	b=OSKICLTXbcjE8rniPQFv4/vYg7BSrqDWgYgcGsvc1iGtJ98PABsIrjSBaDjY3npI4yRi
	 Z/tvhsLVKrYGX9CwGmm50zJPzZVIph5aeRdDk4lVw6uTVrGEcIQ+sEp+M9kNFQuX0K9Eq
	 fbFM5G8UXyYn1dGYamX3hpA+umFFS4hc4a+G4NJ5ejA/8De1nIIs44fxROOIVxB8hdocW
	 jUZPqwzzgSel/AKSEzrrejJ+e8Utml/fQvyoNn8amzDcnTRNflzrIj5CRGk1+NEDOl20F
	 UIaU7oNEi6ymS6JWV8ZixEiWZYFD+bN0lPR5CJTFsbmHamJbCh1wJXhHTROmDPiqskA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797545975;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=MJjMFKLn9rpbYoEcQF5DqKOXlsR4tjGmPxizLc5Qp5c=;
	b=Qtv+3NlGYVGtyMJx0nXNo7tIsqcbbCUl9DWUyHGhmdnp0TKKfnc+/8p4plSfZNaEXZgf
	 hctbWC6vFCOlDTqA8s5Bk5Zam46MHRziSESF4HwnIHB2cAoY8Bdq58GutazRaFel7pqC3
	 mYHyi2I/kr0VwB578VYFMmrNm3O2jLkHW8F6p7hBXwTxA61bMzRCTZzjaGRl5msiugB5a
	 jHV4/NGIuFzR9EnironQ6zTIHm377mH8qMw5Fpq1bhXsshWvz48JxFR5g819ujUwcCMW9
	 e0EqtdVpHybKWm8yTeLVbLXdMllBrW9XayfWqxDhIvYZ+bwcA9CSRBeQN5qXTJPKdjA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797545975;
	bh=MJjMFKLn9rpbYoEcQF5DqKOXlsR4tjGmPxizLc5Qp5c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cuVtZXPDYih4mX/bR3KsXwPYkcEmyXmPA/zdNz+eV/wwaEZId53SxgEXj2Fwcy7v2
	 LL2DYQMjySHjUnwBzB9SJrmhMK+gzENj8uFLJob9S2YbKJ6qdyfROPua+fPSyEhQp+
	 m98Lg0OaK6L6CXLAoFFmkhfhRs3KcvYM0WP9sw/Tfg4w2GP7FEGfQm+PgbMykNDy4I
	 VqO9RIVUJdCedBtXGNtil+vT5vmJhkydfwaehL0PXPPNFmDPeFZ39ojxJVjdcNMUiv
	 S1cUMQefJxz5dprdL0uSk2NDWCnlw7qo+jizloDGlQKiDKcq/dSe9YgGqzTnf34sB0
	 d5xdkCZweh/Cg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F312282250;
	Thu, 17 Dec 2026 22:19:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1E309F3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:19:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1B53560B8C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:19:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CV5d1h7asNHU for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 22:19:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0B65B60B7C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::242"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::242; helo=mail-oi1-x242.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=QW7GZwhL
Received: from mail-oi1-x242.google.com (mail-oi1-x242.google.com
 [IPv6:2607:f8b0:4864:20::242])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0B65B60B7C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:19:32 +0000 (UTC)
Received: by mail-oi1-x242.google.com with SMTP id
 5614622812f47-51f2e9e6987so1011541b6e.1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:19:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797545971; x=1798150771;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=MJjMFKLn9rpbYoEcQF5DqKOXlsR4tjGmPxizLc5Qp5c=;
 b=QW7GZwhLTWYSGo4gsud0LKOx7rFm+d77dFH4ItnyHppbD07bzJVSlnHGAEaWKy9lRi
 ZMreBKIFox3upLTwGjyw3J2SlRLHVao2nzOrgfILpCnwHFjRGLhvgTM4Q4hH01VEpp0K
 oQ7nJ1lmDYpWlmXacwX3QEY2d0GayMexZc13s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797545971; x=1798150771;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MJjMFKLn9rpbYoEcQF5DqKOXlsR4tjGmPxizLc5Qp5c=;
 b=edsV2p2d18GJd2vQUvbNOzm/JP5hKrCfk3FJTxKpVdnSY0Qom+yIPaiB5elBLsb3Jg
 CMVmlLU5MFySHs182pQa5thJrfAkzaySXVVCXPp40jv9Evgp6RzANIuVZABnLA7HGvmN
 K39D+f802ZeBExGaF9YcKN89w5tqGeJQCoNhOzRtz/c6lV277sHEo3PkvrvdziJeA0fq
 CaK0/kPaPNnmaT1KOqu8T2fjzLulJ/xSmWitgsNXstSGhdvE/tn3Vxr8mB7Z9mExPqTX
 U50+So7/642Rg8q9Lg0TRJbkNE+/uWGADM3I816sJf2Vk+mg7EAeT07WsHbSGBjhEGTU
 dSUw==
X-Gm-Message-State: AB4q+uHke8eF6NdQEXtLJcQ+MNh6Ih38wDI3KbYu9VgWNK2igGndz40j
 sH7kj58giI4WCtiuJan144blf4kqa4aOyqGjkJWazEQa7m94BrG7TV9RoG8ibivR4Rg=
X-Gm-Gg: AZFdTZd+Wob1Ucte7JpYIZkFbvmuol86E6q3Z3Th0llNc3vKweziQ8GJvsHEYtyB7Pj
 3KNNj95K21Ej//JZF0/jXDSicsL6cGXdJUl4xQVF/JMGERuf6H9418fevuBy5haX8aePRCrxNBv
 dA6D1y1kVuktw1dItQVJS7EdGdQ+KV8Xb7CKoNVEOQy05MKmVKi8MrVdhCgzEcD6dC+XPEnWCZY
 hKloyny9psT7v4gTVOyGY+xz2pgQdkH6pw2Lwcea1k/BRmu3VXksPDz3IS6oQ1MEAyPvgkCAo+j
 C3IOgndW7Qrssl0zNJIfqS4jyH50LOgmKqqe1BUEzoVArvsJhQyaDrDLc7PJKNG76OaOa57SY09
 MeHSE1zvdZVskQMy+indInUy/56TqHfEyVO9kt0eFQm8WIFAqYyDKm0tOevTGkK9cysiNOERteA
 xnplUEzTOXRkrUT2Z73W2NtZXV+ZQOKEznEj5kNyaQGlffX02cC+ScQqBl3fRL3Wg8jbJJRfcwF
 5B1Z44NKjxSHtR19U0kHPsirtEdbYnl3dpETPhBPYIA3UXJrQy0Xlzm0miX2Nfu471QBn4szSC+
 frTHN0yKWke3YD4DqLu3XZBROu76g6OjLF0NoE6jGGzgJFON6BEwjRRzEU5w+/Q+sIfhBFKik0Y
 +86A35JH09zovgpeyMmlMgVXXjEQpVaFS8fCy1x5yzkYxUlt8cFMUQhxyUjVvk8xKz1x3XNQPud
 dp7xcLvACPN1qunB6QQSLBBSUGXv0r5MI1ndLfbBNayWuDvytEEvq3+JAAuoQ2BxMiHVzMK6+xZ
 g==
X-Received: by 2002:a05:6808:6413:b0:4af:aaca:7be3 with SMTP id
 5614622812f47-58253699f89mr2954672b6e.12.1797545971626; 
 Thu, 17 Dec 2026 14:19:31 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043ecd41dsm7652951b6e.17.2026.12.17.14.19.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 14:19:30 -0800 (PST)
Date: Thu, 17 Dec 2026 16:19:28 -0600
From: Tom Rini <trini@konsulko.com>
To: Aristo Chen <aristo.chen@canonical.com>
Cc: u-boot@lists.u-boot-project.org
Subject: Re: [PATCH v1 0/4] cmd: pstore: handle the dump records as Linux does
Message-ID: <20261217221928.GA1236623@bill-the-cat>
References: <20261128074801.11306-1-aristo.chen@canonical.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="7tMjVrFDWN9X54UW"
Content-Disposition: inline
In-Reply-To: <20261128074801.11306-1-aristo.chen@canonical.com>
X-Clacks-Overhead: GNU Terry Pratchett
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--7tMjVrFDWN9X54UW
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 07:47:36AM +0000, Aristo Chen wrote:

> The dump records hold the panic and oops messages of Linux, which
> compresses them by default. pstore display does not show a compressed
> record, and pstore save writes it as it is, to a file whose name ends
> with .enc.z. This series decompresses these records in both commands,
> after a fix for the names that pstore save gives to the dump records.
> Each change is followed by tests in test_pstore.py that fail without it.
>=20
> Patch 1 names the saved dump records after their zone, as Linux does
> and as pstore display dump <n> counts them. pstore save numbered the
> records that it saved instead, so a record got another name than in
> /sys/fs/pstore when a zone before it held no record, for example after
> the file of that zone was deleted there. Patch 2 saves two records with
> an empty one between them.
>=20
> Patch 3 decompresses the dump records with zunzip(), into a buffer of 3
> times the zone size. This covers the records of Linux 6.6 and later,
> which only compresses them with deflate, and the ones that Linux 4.17
> to 6.5 compress with their default algorithm. The buffer is large
> enough for the text of these records since Linux 4.20. The commit
> message has the case in which an older kernel needs more, and the
> kernels and algorithms that are not covered. A record that cannot be
> decompressed is handled as before, which is the case of all of them
> when CONFIG_GZIP is disabled.
>=20
> Patch 4 checks a record as Linux 6.6 and later write them, one as Linux
> 4.17 to 6.5 do, a record that is not compressed after them, and a
> record that reaches the size limit once decompressed. It also checks
> the records that must be kept compressed: one that exceeds the limit by
> one byte, one that is cut short, one with the zlib header of Linux 4.16
> and older, one that does not hold deflate data, and one that there is
> no memory to decompress.
>=20
> Patch 1 is a fix, and could go to main with patch 2. Patch 3 adds a
> feature, so the series is for next.
>=20
> Each commit builds for sandbox, sandbox64 and pinephone (arm64), and
> cmd/pstore.c builds without warnings with W=3D1 for these and for three
> 32-bit boards: r8a78000_ironhide_cm33, rpi_4_32b with CMD_PSTORE
> enabled (64-bit phys_size_t) and tbs2910 with CMD_PSTORE enabled
> (CONFIG_GZIP disabled). The last two also link. All pstore tests pass
> on sandbox.
>=20
> I also ran both commands against Linux 7.2.11 on QEMU (qemu_arm64),
> with dump zones larger than the record size. After an oops and a panic,
> pstore display shows for each dump zone the text of the
> dmesg-ramoops-<n> file that Linux has in /sys/fs/pstore, and pstore
> save writes files with the same names and contents, to the host through
> semihosting. This still holds after dmesg-ramoops-0 is deleted in
> Linux, which leaves the record of the panic alone in dump zone 1.

This reliably fails on arm64 sandbox:
https://git.u-boot-project.org/u-boot/u-boot/-/jobs/181856
https://git.u-boot-project.org/u-boot/u-boot/-/jobs/181855
https://git.u-boot-project.org/u-boot/u-boot/-/jobs/181788

And since that's not part of Azure, if you can't reproduce that yourself
please let me know off-list and we'll get you setup on the contributor
side of Gitlab so you can run CI jobs there.

--=20
Tom

--7tMjVrFDWN9X54UW
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayRf6QAKCRAr4qD1Cr/k
CvXHAP0TtGp0f3+FolID4PqniJikucDz4+NIX1BYFPuB5KTy9QEAyAFekQ3dGCBG
Fa0/lJPPYNx8YlaWvyg4o7O5N41JmQ4=
=FDhk
-----END PGP SIGNATURE-----

--7tMjVrFDWN9X54UW--
