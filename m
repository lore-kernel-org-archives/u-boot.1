Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 048AE606A320
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 20:53:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=aouvrAhj;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=LfNgeVPo
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BD17480F50;
	Tue,  1 Dec 2026 20:53:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hjzdXW3S4ldI; Tue,  1 Dec 2026 20:53:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DD30A81099
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796158413;
	b=kreM6EDPMhbsrcPLdGlTAI96OLnf5CcZ7EwXrR9q/eYHkttiy46vIRBqWC8SKscUNQlm
	 DQJO3DOjgMEptHq1IDFjNSsXS5F7FoCtdGSC8yiyBX51vWL41vtxUyS5HhETQ+mX5WcE/
	 lMeaYuUTvQ8ibTyxhyVW0cycZ3wmQ7uLdXVbPS+9hnbErfZ4ZrIXDG5g+8iqKnPe7UZex
	 RX3+qZbxJoYdtozxKEU74WJ/GIuxzZfVcBPYe9G2ZU/95lN8PTpsZMinKZRgUoOF6w7x3
	 uqRXEL9tUqogjVLzAlzdoEgi1SWiwBEbRjWnfGMuQBuiP5jjwhmDWfbjq+ac9xcGyuQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796158413;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=tZOR7nflQ0c0wEsjSi4mZ1++ggWUbH6cA5X65uAzO/Y=;
	b=CtRzLcmMriKoBh8E7cVZBQCQWBSLaUVq3Rb05I0N5vCH/ugIyCPduZ3PcjiKkaB92ZpK
	 BM6MGwTI1O8zYcJjCVsnFH1uDSdyfw9z4mkJBaAt8EEu7Jh3ivw/qHbD7z320ZWZeHIps
	 sgTzz8jPVv7uxS/QZLSSnpvGKrIvWpxdRT0ZvyyEFMYVyMIcj7G9uPEjhPDZxQPqkTViH
	 ixAs64pe2xcDqTr+aTfxkfec6JePV/oUG/CGbEU/zYCT2UHZu8FFviv3EcYCh60491xRP
	 z7dO92mM2wXpPQPBJDj5XN2b0Drq2blQUgtfWotBDCRfi99Yt/gBLrdG6g5wt7DpirA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796158413;
	bh=tZOR7nflQ0c0wEsjSi4mZ1++ggWUbH6cA5X65uAzO/Y=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aouvrAhjWrGuvk5wmhqPN/TYXM8vdKNC6AjGPvSJ6z1yylHTS29QFOr3EJCx+3TsS
	 qVvLovPi6Gk1f4V63nkbIe4aGtiTT7yykbxYYgeTC7fJThpc7YJOR30BVRbkqNBX0+
	 wr6tAC+PEW+lSqBtuOkATId2EF5hfkmkVN3yhfMyxj4YMB7eDd94mC/RifWfTb/KU+
	 3wZ1Kh27mDONAcfsuHzUrEl0+rBJK7KooDVtgsqVXHC85+AIDOiLKTu486TCseY6c+
	 KAYW3Da8r+dOrzHtFuKWit1W8jnnUqHrgKs/o2XXUNIPDA8dMRXtxVmLDDDRrb066Z
	 Q5UyK9juW7Yeg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DD30A81099;
	Tue,  1 Dec 2026 20:53:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7550E472
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 20:53:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 62A02406A0
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 20:53:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q2ReMw8yKYfY for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 20:53:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 797D24069F
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::1131"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1131; helo=mail-yw1-x1131.google.com;
 envelope-from=asrinivasan@tenstorrent.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=oss.tenstorrent.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=tenstorrent.com header.i=@tenstorrent.com
 header.a=rsa-sha256 header.s=google header.b=LfNgeVPo
Received: from mail-yw1-x1131.google.com (mail-yw1-x1131.google.com
 [IPv6:2607:f8b0:4864:20::1131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 797D24069F
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 20:53:28 +0000 (UTC)
Received: by mail-yw1-x1131.google.com with SMTP id
 00721157ae682-8b4d26094beso105209897b3.1
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 12:53:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1796158408; x=1796763208;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=tZOR7nflQ0c0wEsjSi4mZ1++ggWUbH6cA5X65uAzO/Y=;
 b=LfNgeVPo7aJZRvUtLgwTjFHA+mf0P55i8ohxgbvFJoO5fsYjiR42LjLRCpyln76lUu
 5+p7n9YDKR3b5Uz8WBnWmo07oDxshSR20UAbNYIncruCWC9OPDNqFn7UymPc9QAWQ2RF
 eG/FIMBUHi9IAJMG9riQc3/x+sZx+WSM+udjj+jEw4Mdm9QpYjCRXJDHPoL8tQ/IRQnz
 coveCyCjp7ky+estlHt2/XUN1xSkYbfk46ycvYbO3o+xdkqaRk2BjjWNmwt2S0L50jCR
 56YfsXkZoCOL5LjQbS1xCz27xUACQOhvAyNdMwicHeC7BPTb1hD70b1v5cuuXMSmdlOb
 dlhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796158408; x=1796763208;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tZOR7nflQ0c0wEsjSi4mZ1++ggWUbH6cA5X65uAzO/Y=;
 b=iFFVAsdFIcW4iaQe9dIelh6jDXkAE2b/3vwp/uLIn5VHqd1+if4j29SwFM/gyQ6BVZ
 TAdD9QoJM7MLcC8m9MFNP9i1kglHq6IfYcg9DQdgTb6FKUEqBpJ1xPp+a1MusdqiCArz
 1BdrfKjGKOWfutPH+VCQJcKadiEP90JSjHnUsOtXiynj4sPC5x/hbloCQJTkIqqxjgOH
 tbEEzZtDu6o4hdw0Rx36VHHmvuqcVcVjM6SkLHXJKc70ksP254I8BbVW7hzL0G7btxUB
 qute237bSIvuIxjuE6qTIMqwAyCJdvszu0BqkTpVUQoaF7cc4jZmPM3Z9aYj+mnEpz8T
 HLzQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE4nwHd4fZu8I73aSCe+YDdUBVXFnUk5XrSyyB4d0N4BuWFOBhSwdgIXCXXEuG8n3WG2nWUWGA=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9VpIOCiagM5qiX5jnqwYmU+HmRVwhHzVYRRlduvtuupmQZyOlM
 4k0Ieaw0eo6mgvlou/SKGxjAY48MBC0VYXZepqr+1013QZHoP4HWz+pBIDWLd/eYJhMvqpWFrWH
 J2CaCNxr9b3BN51dH5zKyZwTwjkZSEOP9Y882OWLRcg==
X-Gm-Gg: AZFdTZen9RwD+MwQYSziwfwZTG9a/VBgK3C88oWBHBZl7L24kvKKmILJ4Q7SrGpgzOO
 cdwGuN17as1xQE4e7gR5jQAKQAvsIgBYWRlB4R3Tv8Pc+GzCj+TePsivU5l9kUBoVz8EKcteMXU
 +PpR3CTm8vHpd4g+h++9q7DkkWqtpqL/dYqEEXikxSx1kIsKd8LCJogCsQFj97TiuN/gnIeaGRs
 tqYXgvxgvcNf8Xk5UZM4ZQ8wpzyzgPgwbBmJnZ9jTqj2ffRlNHZhv+SYm7kpamLD0Z0oVIUWJzD
 FFwLMpCA1WQ1/hT7Nw62YdxRYYmnYyiru06mAVwVdXs+JVHZ0PBuSbUHYkzSbzk712webDsqi2o
 YftNtmYv0Qrw/9tZuUWc5+ljut75b9a33sdasLWdLI/hX2MdHbU1RANy+E+GzW0vUFaCvkXhTMT
 SHYs01VUvDutkcW4ezp6zWafq7DQ==
X-Received: by 2002:a05:690e:1442:b0:67d:ea17:7b19 with SMTP id
 956f58d0204a3-67df43cb910mr16212557d50.33.1796158408033; Tue, 01 Dec 2026
 12:53:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261021-spi_fixes-v2-0-78af1e8c8c3e@oss.tenstorrent.com>
In-Reply-To: <20261021-spi_fixes-v2-0-78af1e8c8c3e@oss.tenstorrent.com>
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Tue, 1 Dec 2026 14:53:16 -0600
X-Gm-Features: Aa3M54q8ej2AyEIbfddSnz-1lW0lOIrVA7Qbf5rNwhOn7-NwBQcGghYjEmDKepY
Message-ID: <CAEev2e_EZa5JxAS_vD9qUBmp3r_U2y5sNgWDYUu98Zmd6pE4GQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] SPI/NOR Flash Fixes
To: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>
Cc: Vignesh R <vigneshr@ti.com>, Ssunk <ssunkkan@gmail.com>,
 Jeffrey Yu <jeyu@issi.com>, 
 Shiji Yang <yangshiji66@outlook.com>, Boon Khai Ng <boon.khai.ng@altera.com>, 
 Flaviu Nistor <flaviu.nistor@gmail.com>, Vincent Jardin <vjardin@free.fr>, 
 Quentin Schulz <quentin.schulz@cherry.de>,
 Siddharth Vadapalli <s-vadapalli@ti.com>, 
 Anshul Dalal <anshuld@ti.com>, Patrice Chotard <patrice.chotard@foss.st.com>, 
 Johan Jonker <jbx6244@gmail.com>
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

On Wed, Oct 21, 2026 at 8:37=E2=80=AFPM Anirudh Srinivasan
<asrinivasan@oss.tenstorrent.com> wrote:
>
> Adds a new Micron NOR Flash Device ID and a fix to the Designware SPI
> driver to not try dual/quad/octal modes.
>
> Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> ---
> Changes in v2:
> - Change datasheet link to use Link: <url>
> - Update DESIGNWARE_SPI kconfig entry to pick SPI_MEM
> - Link to v1: https://patch.msgid.link/20260803-spi_fixes-v1-0-33f36e7641=
04@oss.tenstorrent.com
>
> ---
> Anirudh Srinivasan (2):
>       mtd: spi-nor-ids: Add variant of mt25qu256a chip
>       spi: dw: Add supports_op function to reject unsupported transfer mo=
des
>
>  drivers/mtd/spi/spi-nor-ids.c |  2 ++
>  drivers/spi/Kconfig           |  1 +
>  drivers/spi/designware_spi.c  | 14 ++++++++++++++
>  3 files changed, 17 insertions(+)

I was wondering if you could pick this series up. It's been sitting for a w=
hile.

Regards
Anirudh Srinivasan
