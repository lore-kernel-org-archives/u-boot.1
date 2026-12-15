Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 466C2606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 16:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZZcV5kL9;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=bi+9xmr3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0D0F7404C8;
	Tue, 15 Dec 2026 16:38:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vSiulWPJXj8B; Tue, 15 Dec 2026 16:38:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2C0FD403F8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797352714;
	b=sexINHGrKIFO0fIlIK8EZPyEo8WMoj+dcT6Nawg19dBm+z/WGlDMGwqfG2BJtLqHVaAf
	 3ImDqzHvSYpYuQRmNK5Xk5kCP1tI43Vr4A6foYRfb33T+3JRx9PH7D2j3enmCny09rAIv
	 TcaxKqIBfmfn1YgBDRUGhKfMuoLl/VqUCpd70ziYfbagh0RFQ7bN+5ZpkmlKykvappo6Q
	 NaSWFmLEfqYXzAvO0Yr9XhMDl3NXFzk0T7cKLZ/GqH3s3hl3aXqSTGI9Y6QwppSjvZswC
	 QDOoAnRAHgEXSaTREvNQaBzzNWP2HpM0eMDmzfnMz2uj7g/YIQG+qrPCcazYMI/magQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797352714;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=at1UbpRT8jrGtPNbBwZ7z/gzPgbMnyzcgupKkynmnTw=;
	b=nNWbEkzD4dMWsHvyrAB3aWSdc1vNqGPljXmuExGQ8vUWx32eShAHwLORffRrzYKPelG2
	 zd5+FZ4HI+EwNFDQWs6YrG+mwvDmixP1XFYedbKhk8A6G/7oSAQcyeV2f52nFu5TpjqJa
	 dRpovz+cZuhTHcguFUpD7/sU7RRDhwBm1zR8VCYVuJ1MOFWpfs3xXXuXaKVl9Ni6tWYBG
	 zYVQd/uQNYFuHgdcj6jA8nrBFczkjPLvo3GJe3kuXhIobt+KqYaw8s2uIGYGVzRpeIRMe
	 2hMRw0D64AvTgCDt1YHTVxAauBOZv6Q/kttcCJ2NP9t3oj0LOXsvGBXIqPwa5hA5ddQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797352714;
	bh=at1UbpRT8jrGtPNbBwZ7z/gzPgbMnyzcgupKkynmnTw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZZcV5kL9lHgqI5nElZ+Rd78CuKg6fMR7py9GeAbyY26peEWsfbsorOMAD5VGaZAvY
	 4EZzoQXH5bLVjtgRX3dMnTeltjc9eNw9fnFH7XzAVMPuzpWjk+aiQ83vHRCGm+Y+P9
	 ICpXqOyuaKSnNcPyOOxowgYOIlP/44B5j3xADsFi5Ajz37jtB0cCiw48c98cl9waWB
	 aoKvgpRHKemIMFNNzEthBcrVj3nk6NCqpBsXOYHQn2qXgQuTT1WOrhnqmByssZXomh
	 cdzl6vR2AYsiHkv5plaEdyJJCJ3J8Uel0ayEkwVmM34UAIb1SXtQFjpfXkzQdt3Ao9
	 MbMJO4hjgM0jQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2C0FD403F8;
	Tue, 15 Dec 2026 16:38:34 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id DEA0C364
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:38:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C3CDD40635
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:38:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l2ITNZXwfkEW for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 16:38:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4F39D40626
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b131"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b131; helo=mail-yx1-xb131.google.com;
 envelope-from=asrinivasan@tenstorrent.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=oss.tenstorrent.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=tenstorrent.com header.i=@tenstorrent.com
 header.a=rsa-sha256 header.s=google header.b=bi+9xmr3
Received: from mail-yx1-xb131.google.com (mail-yx1-xb131.google.com
 [IPv6:2607:f8b0:4864:20::b131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4F39D40626
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:38:29 +0000 (UTC)
Received: by mail-yx1-xb131.google.com with SMTP id
 956f58d0204a3-68081eb31cfso1045528d50.0
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 08:38:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797352709; x=1797957509;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=at1UbpRT8jrGtPNbBwZ7z/gzPgbMnyzcgupKkynmnTw=;
 b=bi+9xmr3tI4n3ulLPacbd99Dsa6YO0bZAPOxrqlCcOH3cbMHiIo+8Yq+Cyvru2e9NO
 oknJ6jf1ulTMi9XS6nkxdUXPSPas5JBUi925iVELRiH0McHW/NAoU6PUAKsb4dY26V3w
 cu0DjGKHOcQogRrXe8i+YruuLrguvO78CpNHtFqeAOa05rfQ4NN91XTCQ8rq5xFs7mPw
 XHH28/L0RKE77xYvQaaeRi0uzkyd4lyVkPBjVpxSkDN4ghQvm3+cDOEm9UIoQ/ICt995
 yqPsdR6VKjAHBkgQjZqXtzE8f1pyv70PynN9NVvRyndHUHe+697avv4XRyTlp8nKPSk1
 PW6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797352709; x=1797957509;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=at1UbpRT8jrGtPNbBwZ7z/gzPgbMnyzcgupKkynmnTw=;
 b=Vv2XzgraZaSbZeqaA4A8/f/xg+2xPc7pRQW1kkPu6pMy/Kje1ZhPvFgLSGl8Bea83n
 ne5P4XlN14CS7OqCD1a9MJKs8O9zzjfdFnncsCs4XauJyHcdEyaEf8m7qcWKRWo3ST6b
 s7C00lhKzM1GQKzS8SmggLiybgbzN0D5IRAxhU1vwFPfJR7iYElLm3qu4c0CjCNe9rXr
 Qh2tSUgJ6LsBWALG6ct0lcr6HCa+6e5+Ecra/yozxqfOUK6lbgi3+48VzC8jBTc7s1QE
 DYMpI98XflJbjkN15MkBHmKiqW3QUSA63g5ww2kezzLe2dcD1seLEeZ7WAVa2Y+WXhf7
 AASw==
X-Forwarded-Encrypted: i=1;
 AL+hErH+1fpe1IkJh1INdyNOLwTh3WiXqQGvxeToxUaANAqMuRQ5sV0X3eNiadOVSB2rewkLSS53NvI=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEgjnVWJVb51srPJS6Hxl2FcW2lQp8so1VvJedFTGcZbCI9A7eH
 GF1P1Bv5qBw0cOsZomdDF7Ge1tnGZjd06HJ3J5pQjNJlQ2QZx0tFNBcUkvMhiPtLxtZbfGRcjIh
 j1z3xMEFH/6QQt5WeMk8vNA40qzt5fDiD/9GbqhKyZg==
X-Gm-Gg: AZFdTZfXbgd8V0aTyJhYQr1QhfKW2TloVDlwszaWAm6AFp0gqKwkilVKSWZ8r4oaW10
 /3IAN/OBvhrifwf0n8+m9wNCIcddq04yZwB7voCCjOr8Wa88ubsbMZj6HTIE86O2AzciDWkDriN
 wn1a7Rblp85LRsj4ED2q+ldYrqPj+cKf4Gm9g4A7IPZiNyFOY6xDJe/hStbYUkmBH03knT04wNf
 k4W91IUbTa99VxFxb1ZzSgNiLbb7vn4IpTYa3Fyj58TyQF3CFiGDsJDwOYcJYqDYUCansFR/RrA
 wp6RctEnEgB9TJMVxF5koqakMDFv/ERSFGTEHEg4oLh8K1qZATlltUWkrmMVtlqaD5gKGHgboE6
 WHWCTUc6dCAdCyXoD0Am8x5T3mJ+iafWYRQC45FUPD6joxIL+2ECo/+Z8liSmq/4NonM=
X-Received: by 2002:a05:690e:4803:b0:67e:d163:c840 with SMTP id
 956f58d0204a3-68067e7e5bamr1818119d50.84.1797352708710; Tue, 15 Dec 2026
 08:38:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202-spi_fixes-v3-0-0b87af2005b5@oss.tenstorrent.com>
In-Reply-To: <20261202-spi_fixes-v3-0-0b87af2005b5@oss.tenstorrent.com>
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Tue, 15 Dec 2026 10:38:17 -0600
X-Gm-Features: Aa3M54oQRAObUbnHqK8MmSvxbdL-c0g5n7d-Z3E1JlLhDlW1T3QylZIEoX1v4y8
Message-ID: <CAEev2e-MqvBK4s7FLfr2WeiJ325Vq-=G1qhUQ5KR69MGQXNVOw@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] SPI/NOR Flash Fixes
To: Tom Rini <trini@konsulko.com>
Cc: Vignesh R <vigneshr@ti.com>, Ssunk <ssunkkan@gmail.com>,
 Jeffrey Yu <jeyu@issi.com>, 
 Shiji Yang <yangshiji66@outlook.com>, Boon Khai Ng <boon.khai.ng@altera.com>, 
 Flaviu Nistor <flaviu.nistor@gmail.com>, Vincent Jardin <vjardin@free.fr>, 
 Quentin Schulz <quentin.schulz@cherry.de>,
 Siddharth Vadapalli <s-vadapalli@ti.com>, 
 Anshul Dalal <anshuld@ti.com>, Patrice Chotard <patrice.chotard@foss.st.com>, 
 Johan Jonker <jbx6244@gmail.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 u-boot@lists.u-boot-project.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

On Wed, Dec 2, 2026 at 6:28=E2=80=AFPM Anirudh Srinivasan
<asrinivasan@oss.tenstorrent.com> wrote:
>
> Adds a new Micron NOR Flash Device ID and a fix to the Designware SPI
> driver to not try dual/quad/octal modes.
>
> Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> ---
> Changes in v3:
> - Rebase on top of u-boot/next, move flash part info to separate micro-st=
.c file
> - Link to v2: https://patch.msgid.link/20261021-spi_fixes-v2-0-78af1e8c8c=
3e@oss.tenstorrent.com
>
> Changes in v2:
> - Change datasheet link to use Link: <url>
> - Update DESIGNWARE_SPI kconfig entry to pick SPI_MEM
> - Link to v1: https://patch.msgid.link/20260803-spi_fixes-v1-0-33f36e7641=
04@oss.tenstorrent.com
>
> ---
> Anirudh Srinivasan (2):
>       mtd: spi-nor: Add variant of mt25qu256a chip
>       spi: dw: Add supports_op function to reject unsupported transfer mo=
des
>
>  drivers/mtd/spi/micron-st.c  |  2 ++
>  drivers/spi/Kconfig          |  1 +
>  drivers/spi/designware_spi.c | 14 ++++++++++++++
>  3 files changed, 17 insertions(+)

Could you pick this series up? I've rebased it on top of u-boot/next
as you'd requested.

Regards
Anirudh Srinivasan
