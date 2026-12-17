Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 830B8606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 12:28:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fCfdQrZ3;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=foMhExqS
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 138ED81E55;
	Thu, 17 Dec 2026 12:28:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4_giY_yDudVy; Thu, 17 Dec 2026 12:28:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E55B38111F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797510487;
	b=F9rpt6WvIZtIeUqk2kYV0JcKHEHsR5dh6+HFarvJWW7377+tuma4YliILIdv7oTungFv
	 KSd9dxVzhDyerCgdNggq/oogw07E2iq74bkeHbE+pguSLDbjAhjVBcqktOfUXpI8dFxE7
	 cLXzE47KPi6/m9KKx/eVeLH51WEsE555IdUp1WkGiiXmjHo8utA1xrJCqPACn3+JPzSsN
	 KePK+ingKE+hKYA41Uznnn1CIc60jPfq+gEG2vFcQQ94zAxcwOg20aT6x7xB2G8w4ODVN
	 C+AHfefMX68yHRw2XKfzTk6H8qFdkEGDLYDvKjccTqF5siM97nGrmZ87Tw5f+qosl1g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797510487;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=78JCxzELPZsnVirL+0r/nk1btcN3cKa2ueMbSnVwYGc=;
	b=GTeqBDCnXi+2l+NU6NJ+sf2auxYOcxk20V1BarChmPsi1Rf9v8xPfrw9/bk30ZIdwtyI
	 1Ag0UG4bW6N19WzgNc+gCMbAoBJkvkyQmgo/zBT6MFGFNarfWhbOOnZov/7lwsnFyA5cB
	 bdRgJWBKEBQEpwzuNNM0XBXJRVZAi2zcy5sRzX+DH8RIKdk4Ki3lbp4/jmX82l9PlsY4B
	 os2OX/rRJ47zTXZgDEvy9dYrg4XpDlP28JFQFvqjXZaUUJnKaiEqa+d5IcQ/VhYhso7AC
	 yGn2h2CJUOuzLXkfO6WnsbzX0lfVWYBV26jZ/Rbru5FxjzgSPoCtb1O5RWFHJo29B7w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=foMhExqS;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797510487;
	bh=78JCxzELPZsnVirL+0r/nk1btcN3cKa2ueMbSnVwYGc=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=fCfdQrZ3K+Y1RfJIo+406AcX24U9pFDHdXsLd94qvwzD5XoNpAoGVAt0AXBdJ8tv4
	 rCHphHkTGDQ+NdIHpc4Na5+aJxrlbCGcK1VCNP+MAIPan7YVk7GbS03TNLi1rJm9e0
	 F7VqMC5Z/uGPmd9C6vqPUeX8+OJgfVY5sb6ioYRwU0eij7AKeUfgdvmjhALV90zk2w
	 VicY//m4NczKLzreYbGLoRqkckt2JoQHJ0htnsDxVC2MEXiVqvv0V8/8eEVADmYh/o
	 Ju8CVTJ37Gn96j8wclkCt7PufCK3lWr2oTHXzasnd2OtuhG3gg37kJ0o2l6Bf1n9io
	 f8h+T8h6c/PGg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E55B38111F;
	Thu, 17 Dec 2026 12:28:06 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 20F5D75E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 069F78111F
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KkeYus0gCxXj for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 12:28:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 88E4F810FD
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=foMhExqS
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 88E4F810FD
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:03 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bd999df950so5598885e9.3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 04:28:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797510482; x=1798115282;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=78JCxzELPZsnVirL+0r/nk1btcN3cKa2ueMbSnVwYGc=;
 b=foMhExqShpfkc5pZFmEVwbRAS0e0C0Z+Dc0uN7NBw6NnixQmyHXQumUx/nI4R7ZiU6
 tWYZZLexYw6WXH66qVmF3fYVOue+K0y4VtrutxmSTfBnvE5u9VTyzl6w1vjcbOlw43nw
 rGtj/E0t/MZEQNGztbni3YQ3Ikzdhoez373KF6NDNC9EDzQaFQ8HiGGSIQC0kgwii/PY
 STBnXeGMsX6iiwu+wsMzxWbOdkZjMYJTRfLFbPrglIRslRxLKZunuii8ixakHYvtz4Hj
 OT5HqWAsc7PM78iMdY+AZ2te0s8jjX6RHolij352Xg0xj+R8ANxHondzoWozzk81LAD0
 7m0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797510482; x=1798115282;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=78JCxzELPZsnVirL+0r/nk1btcN3cKa2ueMbSnVwYGc=;
 b=K+kfsapE1q8sIKW39YJLxkzqCEhMvwO46BebzZ7yar+KNmIbmFB9nVFjUByHuJF9kb
 aRXQqbwzCTxZts4+DV1n2DkqR4gaZ2BGKBmxflLPpNMDqvusKpde7gBLjP8J5BPLly2y
 9Ftk1fQHftFsBuY1vxpl8pdC+5ZKYv0OSs8s7ehRK4ti6oPvIHy0RXaLdOqRflJ96Cnh
 fRg6Nki6OTwGc5Asu3w547/P/GI9YA4AHOMjhSgwb6DbS4Qcym8s9XD6My3v8aH8zAXk
 fVQeAhHR5DI4w8PWfc1FG4gltmNNNAF5N10+ENESmGjbTCTkAOdf1zwxAerfFT0HubpS
 mEag==
X-Forwarded-Encrypted: i=1;
 AL+hErHiKFw/IzSf1q2TUlxYV8VasigpSa/a/S02tfAsaN5nY3N/3yulxxMts9vlcgxu0JykJKoFyKQ=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHNki2aEa8XZO900rnw0kWM8uPh7zseZxKrI1CKs4qOaP2rKQgp
 XXkGbRBOb/xg8R0/uJiP0Pswm2lFi27LqTYoLyNESYsLy4ZOOBPB8g/MH4iMJhP0yig=
X-Gm-Gg: AZFdTZeNFrFBSkdQXd3Kr43XGMQ7myfuN5Lwz4t0yhIKOuloVQor36Z3OoshCVnwmeP
 FQehUlFzZzZbNiadc/JikU8A0oh9vr7T2Qa43xg++/rTFfx2ZVFTQoMmroPTxooLu8Xx/3u0m/T
 rmdLLCOSNMtA2oTI9lenGGfuJp8ZW2TRmbCSqAgwwAl1yFciEcNLu2NQsz9qXN6jyfHrq+4opss
 b0r54+rUAUZLW/x5sDbdHYNXApxeqfvG40bKVZjQVZV95HPmNzni8iHETrL1FdMIhMCG26D6UiP
 86SjDfaW2I4BOFpd47ssmlOCptZkZXQQ2HjRXmXTe3Qa8lry7fWBoMSdN7odgY0gYn3Xq6pDhS+
 ixkBpcgT/fLe8eAPn1WQMtXtmi/sKuA7Hb5+1BTjaKCql7ET+Gj/iD2m/46kCL5KQMg24NAfoaE
 OH3dzDBQMkpSpBnkgzNvzWFtmkCt3Bo2YfzgvRlDnEMr9MxjzNyh55nsZm1LZHEVMfl5um+HN98
 5r2oN8r5BV1h7kST+1/tYLmC8TvWp4PqgbCVgxPkAsBf94tt3u6sJGqTbpMpptvRdrqe1FTc0xN
 /mjgtJUDm/O6KtmGIbKpxrx/5+Oa+UqG21syki+aZgnkKBoZjwyZD9PAty5GUVyJ70y2IyMiaRe
 UidGh5mncjOw3V1xgIUTc87XGzdLZZ4UtSYAf6jnnMAANywS1HjWHkLWYBX98d44W6PfVAd02m9
 B9uhbIG3ILzydeITxhxprX1pp/Gxly6gQuW+lShQXI/aqs9elTbD2Ws/nUNqn7znLA1hdLYclVa
 B8SoOzH1wTmpi5Q5TXrwyO1A9N9VpzdFnzyKU/XznsRrHMhioo3uBlmfVU8XsvCd8s4iqeWU/83
 R0HOYUNuEkWyw/QS7FSxEmFOL9F9Pb2yvGP0/gdbpYOAl55V+FVyvfkORPhOcLJlPWhocofAMVQ
 wHNbZgo/SmnnoqAZw/wRmytxMejzuRlSdayDvtF8WEm3+03JyXr3SW7AgC6XqOgInNGrUsow3cp
 eR9mDDGuR/Wg==
X-Received: by 2002:a05:600d:18:b0:4bd:a053:c821 with SMTP id
 5b1f17b1804b1-4bda053ca58mr18753645e9.33.1797510482202; 
 Thu, 17 Dec 2026 04:28:02 -0800 (PST)
Received: from hades ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ecb42d4653sm1181456f8f.50.2026.12.17.04.28.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 04:28:01 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: trini@konsulko.com,
	heinrich.schuchardt@canonical.com
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Hyeonjun Hong <hyeonjunhong330@gmail.com>,
 Seojin An <love09010224@uos.ac.kr>, GEONWOO HAN <gunwoo9643@uos.ac.kr>,
 "Ekebergh, Niklas C." <niklasekebergh@ufl.edu>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH v4 00/15] UEFI secure boot fixes
Date: Thu, 17 Dec 2026 14:26:55 +0200
Message-ID: <20261217122750.2860410-1-ilias.apalodimas@linaro.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We had various reports from individual researchers that specially crafted
PE/COFF images might manage to by pass UEFI secure boot.

Turns out our PE/COFF handling in efi_loader trusts the image more than it
should. efi_check_pe(), efi_image_parse() and efi_load_pe() take header
fields, the section table, data directories and the certificate table
and use them as offsets and sizes without checking them against the
image size. A number of u32 additions can also wrap around, which
makes some of the existing checks useless.

The tl;dr is that a malformed image can make us read past the end of
the image, write past the loaded image, or loop forever. Most of this
happens *before* Secure Boot gets to reject the image. efi_image_parse()
computes the hash we authenticate and measure, and efi_load_pe() sizes
and copies the image before it looks at the authentication result. So
enabling Secure Boot doesn't protect us from any of these.

The series is split as follows:

- Patches 1-2 fix the NT header size check in efi_check_pe() and stop
  starting an image that can't be measured when TCG2 is enabled. The
  latter needs to go first, since the checks added later make
  efi_image_parse() reject more images and we don't want those to be
  silently started without a measurement.
- Patches 3-7 deal with efi_image_parse(). The first one is a cleanup
  that merges the 32 and 64bit paths, so the checks only have to be
  added once. The rest check the headers, the file alignment, the
  certificate table and the regions we hash against the image size.
- Patches 8-11 deal with efi_load_pe() and the relocation code:
  sections whose end wraps around, raw data past the end of the image,
  the size of the copied PE headers and the relocation table.
- Patch 12 checks the certificate lengths in efi_image_authenticate().
  A dwLength of 0 made us loop forever.
- Patch 13 refuses images with a subsystem that isn't a UEFI image type.
- Patches 14-15 add unit tests for all of the above and a py test for
  the invalid certificate lengths.

It's worth noting that a few malformed images we used to load are now
refused: images with a section that overlaps the PE headers in memory,
images with an unknown subsystem, and, with TCG2 enabled, images we
can't measure. EDK2 refuses the first two as well, and well-formed
images, including the EFI apps U-Boot builds, are unaffected.

I picked up the patches from Ana Bobilloa's original work [0],
which was clearly AI generated but didn't care following up on the
requested changes. I've split some of the patches to be more readable,
reworked some patches that were wrong as well as the corresponding
selftests.

It's worth noting that efi_load_pe(), efi_image_authenticate() and
efi_image_parse() are basically unreadable and carry a ton of duplication.
We need to clean up and rewrite them in the (very) near future,
but given we are so close to the release and this fixes an actual
sercurity problem, let's merge this first....

Changes since v3:
- Rebased on current master. efi_image_loader.c now uses EFI_PRINT()
  instead of log_err(), so the new messages are converted as well
- Split "check the PE image ranges in efi_image_parse()" into patches
  3-7, so each check can be reviewed and bisected on its own
- pe_range_ok() takes (image_size, off, len) and requires
  off < image_size, so an empty range at the end of the image is
  refused. As a result, patch 9 also refuses an empty section whose
  PointerToRawData equals the file size
- A FileAlignment of 0 is now refused instead of defaulting to 512.
  512 is the linker default in the PE spec, not something the loader
  should assume
- The extra data after the sections is hashed without the overlap
  check, as EDK2's HashPeImage() does. v1 refused images with a gap
  between sections, which are valid
- Reworked "make room for the PE headers in the loaded image", now
  "copy only the PE headers to the loaded image". Instead of growing
  the allocation to fit the headers, refuse a section that overlaps
  the headers and an image whose sections end before them, as EDK2
  does
- Updated the unit tests to match: FileAlignment 0 is expected to
  fail and the PE headers test is rewritten for the new checks

Thanks to everyone one reporting it!
It would help a lot if you tested the patches against your current reproducers
and send a tested-by

Reported-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
Reported-by: Seojin An <love09010224@uos.ac.kr>
Reported-by: GEONWOO HAN <gunwoo9643@uos.ac.kr>
Reported-by: Ekebergh, Niklas C. <niklasekebergh@ufl.edu>

[0] https://lore.kernel.org/u-boot/dacef858-56d7-4708-b784-16b0133bb6aa@gmail.com/

Cheers
/Ilias

Ana Bobillo (9):
  efi_loader: check the NT header size in efi_check_pe()
  efi_loader: do not start an image that cannot be measured
  efi_loader: reject a PE section whose end wraps around
  efi_loader: check PE section raw data against the image size
  efi_loader: check the relocation table against the image size
  efi_loader: check certificate lengths in efi_image_authenticate()
  efi_loader: refuse a PE image of an unknown subsystem
  test: lib: add tests for the PE image checks
  test: py: test invalid certificate lengths in signed images

Ilias Apalodimas (6):
  efi_loader: simplify efi_image_parse() for 32/64bit images
  efi_loader: check the PE headers in efi_image_parse()
  efi_loader: require a power of two PE file alignment
  efi_loader: check the PE certificate table without wrapping around
  efi_loader: check the hashed PE regions against the image size
  efi_loader: copy only the PE headers to the loaded image

 lib/efi_loader/efi_image_loader.c             | 394 ++++++++++----
 test/lib/Makefile                             |   2 +-
 test/lib/efi_image_loader.c                   | 513 ++++++++++++++++++
 test/py/tests/test_efi_secboot/conftest.py    |  31 ++
 test/py/tests/test_efi_secboot/test_signed.py |  36 ++
 5 files changed, 865 insertions(+), 111 deletions(-)
 create mode 100644 test/lib/efi_image_loader.c

--
2.53.0

