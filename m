Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6C64606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 04:35:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0rSKYQ2s;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VsZe/wqo
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8D0ED60808;
	Tue,  8 Dec 2026 04:35:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bBRCBqTCnJ2f; Tue,  8 Dec 2026 04:35:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E2CED60A7F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796704552;
	b=Mmk/Hjfe0YHTys553ffxKfBjHltztrSjG16eWPbF9jW3aVkiR3SR/YKPK8beCvY5BxKq
	 wAGMBEzYjeBEhjWF18Eo3eAJCS3e66IXLVlh5QAFF37MAhIr1GOMrmbtQK/AVz8oIAoCn
	 F4Pd7ETWwHqu8PGps76CO8zy2kF3eSrOhGK21Wnwfu5x+eiD1uDwYOWqcME8tE6t35c3S
	 XFhDbC0YHmT6KsqO9ovpuQ8IMHwRfPsbp2gTCZw7/VPWATPrLBZyqqGgYLTawHHEYuMrV
	 poyzw4mGsrSrUVrfBRIJGS7pSOSMEWBmlTor3aeNnTdThClonD6DIkeP16y0QlWJKtg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796704552;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=yTa1bpBH4yF4I2Dh4uR/1xbX0Cz3iJ/A3TpKJcQFz3Y=;
	b=Jz+ckZWQB/kd5pKxdDDCG78MPDKipuVOZJv8bxKqoc/+zBDY/f8FsVjMKw2Nz8nJxwxu
	 HTWQsGK370NNZIdHuOZpv+qSMQb5xdp/c0ow6JqTOgRS3jbFI9GqdmYL9Se1qTtFux9fR
	 Dq6EPCDjyfzoWOIYBI2ulFvb6C53J9kVq1IsaciTr3/HSZgCAyW8U1l0M5uBWvagRJa2l
	 XWzfiLYUhOoeZvmzdFAQ8ifCh1AtJvihtJccDa+sY13s907eXhIh6/Lrb/Xdn05S0dKCS
	 WzYN2zy4mFx3KkvegAj8oKEwZanSm5Z6sRysRe9ohJchoQI/ARiJuQi8PO71XIokxIg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796704552;
	bh=yTa1bpBH4yF4I2Dh4uR/1xbX0Cz3iJ/A3TpKJcQFz3Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0rSKYQ2stnjbCXXa54ET9J2oLF0ZlqC35bQN8v1G+RAiMn1sY1NgwMIQZpeg7h4aC
	 FOfFSE7aTfkdX3yZzBXeA4hEhfRY1vt06BUmx1wwvteZ7yTOTvWMWAZL66Y54rkeP1
	 DiCpPKZHnOw6Xq0F00OWHuahWBWbW+zB35seorro88b0vJ5CbucNp5sUkJTj6D++qZ
	 VGQihji+Pk9QQ3v9zpVNpaFhRLBEEasEJ1xKrRW5NENCRfcQ3AeNBWNTqksxXBtWkD
	 zHNWB8J7/sH55Exx+8pquhKauLQvyDCjA9u3/oKf5dRIBFSRUhIou9wP8aJ3/C2RdU
	 r2VyO1MV4pOKA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E2CED60A7F;
	Tue,  8 Dec 2026 04:35:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9B175325
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 02:05:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 80A5E80F46
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 02:05:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lAPRJ36ewEkQ for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 02:05:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D8DCD80F40
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1235"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1235; helo=mail-dl1-x1235.google.com;
 envelope-from=asai.6265@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=VsZe/wqo
Received: from mail-dl1-x1235.google.com (mail-dl1-x1235.google.com
 [IPv6:2607:f8b0:4864:20::1235])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D8DCD80F40
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 02:05:22 +0000 (UTC)
Received: by mail-dl1-x1235.google.com with SMTP id
 a92af1059eb24-1a2af4c8d00so5718176c88.0
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 18:05:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796695521; x=1797300321;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yTa1bpBH4yF4I2Dh4uR/1xbX0Cz3iJ/A3TpKJcQFz3Y=;
 b=VsZe/wqoOyzeoySQm9Va+gn3DhLUcedDrjeb/bd89pUx2veAu6elM0PxXzB9DKROJq
 DIKfg6G49suyv5u8ASX3aZGS93f5w3unFJtyFJ3Q33L7g69vqQIVDm22poLmpIJrpB/B
 9B4z2rOojrFb02GYYVJg6zPHkXew40sNbYQRahfmwinJV1GxptOmtYkl61ctVGo+We2L
 609zCV2585lOL/vEHs99wrqdsqnev4KNzsLxMyWymIkfnwthinbmlKACpueCLYSwOfZ/
 GFJ87AFfsoB9RPtJLiZkyFdB4wLTEggpcxmSMWVSvnk4QzR0lwUMYZUGYhXBGyqor3+M
 oMVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796695521; x=1797300321;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=yTa1bpBH4yF4I2Dh4uR/1xbX0Cz3iJ/A3TpKJcQFz3Y=;
 b=ASIkm6KveTDzBb9+APDq5amxZxStRDws9R1xmHHy/LLVIQtQ5ueMoJjT7P0KEvqvDh
 hnRodpHQ4dX8vaawv/Qn7N3c72GphoadYZGM5fQBbIWhpMaqAnb91j7YZCqFHTzQkhLz
 8YYvJH+yidNaPLghKScbUj8K4G00oyfUecmMi02t3NftmgKw8t0jDH6y/sNAvnmsbS9F
 ub3m0FZAPcKh3hOmqW7U1kGAM9uzXMR5gm6HiPAWKli5VfFAod4WtUvRILf7otrQEWqb
 7NeNhR3kMEPPhYA8GSgeUpVwM1p09Nvz3u1bvXFoO6yOLFPW4sWWtuGK1r4gnzGh06Bm
 Ib+w==
X-Forwarded-Encrypted: i=1;
 AL+hErGiuzYIUafVTUTMTxrfZuCmAAxAaDmBrwKwnAIamnLAKMAHj7o8gD3W54Hgy2hChQMxCk9ZJ9c=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9v4ywe4QCbfnHgtL5sYYlWrqOnno21apWgM+IWtQIth55Xp27J
 G+icOejjZmsiT63/Otimv77vT8BdDnDEtIFpJJXBWCYRlkk9ITWt8eEA
X-Gm-Gg: AZFdTZf13dFQo1NOn+DJw0KYMEwdXkGnsEf15HJLLZKX215ylr2qayyM9yvj+uXQD+7
 b1v/P25K2a5Agu4qr415+6jb6lQsyoOi/Y+Y5S+6Mwq+Zind0YXiySVHZ2OaQ8NHqI6pinSv5kh
 qDuMbk46u0JXZnXoX0er/F+idYgBmrFvFsxUqZ7hohCSJpxRgZ7xBLAeegeO0cHIsMh4vV+rHP1
 X8bTJwLvA+1yuVLAOWHua/g4PkyIk5+0BNLu31VLotCXyDssxUZojFlFugTxNncfOLwBOKIFTt6
 QM6hc6J1yUDmrlCMu0LvRuM2w2JYkqdgM2Cx0aM+RM4+rJb4GW15cQBZczQt7YZZ9pSN2o30Rjq
 efv4DvZKR0FTtIwmlJg5UT69nr8B23bL5iwbiDK0sqjBdE1L/mbdBitTCeFJoRgSTEiZgQMxXiK
 7cCE3g4dwxlBfwFPpQfHRPmbCLwmtHvtdJU39EQ4vUNUIScWlzs7ZOCpGaq/FKi52dm/0/RsSD2
 LZDNcR69bjuW7+EbBLjggzbErOv1qLUFBWkRx1U0WuEGiIrpAtFfhcFoYtfDa1sX4b1zI8Tzvjh
 UAlK/H6zBUAuU4D4ya9QTbn0d8SUTBUrq6L84lW8W+D5uz+uD0KLduDg9OQ=
X-Received: by 2002:a05:701a:c9cc:20b0:1b5:283:79c8 with SMTP id
 a92af1059eb24-1b5d706b8b1mr11032504c88.4.1796695521276; 
 Mon, 07 Dec 2026 18:05:21 -0800 (PST)
Received: from X870E-AORUS-MASTER.kkp-group.com
 ([2400:4053:d960:1a00:580:6bf7:f37:7540])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d63d04e7sm40038716c88.1.2026.12.07.18.05.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 18:05:20 -0800 (PST)
From: Shigeaki Asai <asai.6265@gmail.com>
To: Kever Yang <kever.yang@rock-chips.com>, Quentin Schulz <u-boot@0leil.net>
Cc: Simon Glass <sjg@chromium.org>, Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org, Shigeaki Asai <y-asai.0816@docomonet.jp>
Subject: Re: [RESEND PATCH 0/2] ram: rk3399: Fix LPDDR4 tRFCab for
 high-density devices
Date: Tue,  8 Dec 2026 11:05:01 +0900
Message-ID: <20261208020501.367495-1-asai.6265@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261101185441.755448-1-asai.6265@gmail.com>
References: <20261101185441.755448-1-asai.6265@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 04:35:49 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kever, Quentin,

Gentle ping. Could you please review this series?

This series fixes a boot failure on the ROCK 4C+. It would be great
if it could make it into v2027.01.

Thanks,
Shigeaki

