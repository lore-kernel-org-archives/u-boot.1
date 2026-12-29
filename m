Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90203606A68E
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 08:46:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GwW30pTd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=msDIhJeu
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5A2F1403F8;
	Tue, 29 Dec 2026 08:46:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A6fKwFnPPb6D; Tue, 29 Dec 2026 08:46:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9AF5F403EA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798533975;
	b=ejwlyXVD96Tn6kDcHBIngWOjmNKPUBfY3iHOer0CD6bpcI8EhJuCvE0n1gBvQuLdEUfW
	 YYnZg8N9X/4mnyWGQrLBrbLm70LrW4dOTjmtM2FZO/Lrxl+PWEIOJQkMXnC6iOVlOhORO
	 EKP8lhheb/bTNh3VGab/ow2yoOsyS9ionwWQyy2WKQqMLZXIexFqzQT0piA9N5HKu1rqr
	 7ZbbGim6UIOGa6JGrDezjr/1Z6Z9t+N70YJvW8cr6fQDsVUhUQU0HkO+dNz9SRvCrjMsr
	 FaifhvV0T1gqp70XNl6bSYVmUKvJZwh6cXxtfZv+tAQLkuoWxI5OY3b05taU3yYDpbw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798533975;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=4+sQopPKu3GiZW2rDh47eb7K8fv5OwcAh/wBXaywv2s=;
	b=py0adOzsZwEfBKzD8aD9gjnaQUpwpu7qI4/5yVfCOat2APPEm7zUL1cB+lggnAOad/Mt
	 i+ppYxOxqUq7lTvoMqqFo9M9msPZTZrcFFBZTexP8JNseoCz/52bSYbBz13ZXHpIJ8jJ7
	 5P/uzqV2sRkMdYs5+m3wsw2bKPFEwpgpo+ne0y9TBj8Lk9dXzyB+Wel5crUG+4nLKMRb4
	 TQu6QufQT5AhUHGDC7oAhcNjzeMO6N/Wm/vIvFLnU1JeePhDc532Tj73CJIhYpP+Kky8w
	 BlnglH9Rs2fBDroadtckDY3OvbtGhli/S1Re+BfR/yJ/ZNA8CCrFnk3TOzJ3e3fUALg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798533975;
	bh=4+sQopPKu3GiZW2rDh47eb7K8fv5OwcAh/wBXaywv2s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GwW30pTdTNDtjyZh5NoYxaWpXG6O7hyVWmhjt0W4pQKN9yynDhQsihRVr9fbh5vqJ
	 7Pp3kKM1q8cHvn4/7l4sy04wD0WJy9rynuyk3DPIZdDOCiiwtV8xVXg2ikfttmA5Ke
	 P9IqHE1MDLMfGJTnDw/u4r9yhfZnMJ6Fv+1GwM5ekhLSzisON9k4WsaE3VSzURyHvj
	 cTZfTrmJZ9KTIEtjRNPu2Gq/v/5gNYpBNtdITpzq7ZORKRSluaxWExTNFvheQKr1lc
	 /tnyFK9B00YtWT9w6LaGk8RhhQQdPN/eMErrZKTF6T3qATrxFXnyoiS3kb7zyGYmM6
	 z3n48UbvPLt4w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9AF5F403EA;
	Tue, 29 Dec 2026 08:46:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9DBAA3C4
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 08:46:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7D03E4008C
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 08:46:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eXqpPDZ2UPBs for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 08:46:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 88AD240087
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::434"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=msDIhJeu
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com
 [IPv6:2a00:1450:4864:20::434])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 88AD240087
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 08:46:11 +0000 (UTC)
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-4efa6ffc0efso3426739f8f.0
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 00:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798533969; x=1799138769;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=4+sQopPKu3GiZW2rDh47eb7K8fv5OwcAh/wBXaywv2s=;
 b=msDIhJeulI6s6YYG+lK355lDYMsTwrZ+I8o/HVW0HLc0u9mcrpmLiZCj1KzvdekiQU
 b4J//6bR1YYVRer/Maj7zx31sRL+me7Q5Dob5/zJmC0bMT1wKEKHSAzvoJL4zBIbpxdt
 pcRgJjO3PhToJVokVnGnZ+6JaQ8xztFwDAUbATNwX3ys3G8rJNTZOq7jUmHrT7VRr+2C
 IJKCB1mpXkGPqiNSF6eZxMp22cT4wY2U2Iq9Jgn+VbfkcQ0rqxHXYY36SE0m22++OziJ
 G7D2ISa2YXJzLRy8SnGnG565meSRAQvgiVjR40lPSToaWiWzPVdSaL0drClbkpMjedte
 Ho0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798533969; x=1799138769;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4+sQopPKu3GiZW2rDh47eb7K8fv5OwcAh/wBXaywv2s=;
 b=eyl+hjpCDlT9GF0fjG78YldBXPryV/DczMh2RqaqxuHJbztqgGKDcKoVg76mtvZ6yE
 /oRGkH9siwLWaXEeDyO5mRp/I6h5T1nEBrAuaVNrzoh53CpzMmQfBqyIJoIzaLEfQH/a
 11jv/HnxewWNCAAYBKs91DvAnk/LxwcLg+b3X9Xyy3ILsMPHGfbfA3Zue6uKk33V/+QT
 8jYb4qSob8rjSSzPGIQvimbjH5k9Vjpq+Kg4gfIxmBJ0FEKVv5WxwN39CC8x082ASd1f
 M4GZd82426o6d1KdPLlVvDklcF0kzoVPhh5mIwbvs3rggAmyNzdOLDyms5kFD/LDK2AX
 ci7A==
X-Gm-Message-State: AB4q+uE2iVFtCIjSjI+BLwrX1juCTiMsrYJP5elsPnL7eNvsYhJ+1KUZ
 u/8NDZ3O3+h0qfGCUhW+zJqX65Ya+YWdmEtSISJ7CAe3JDHzkAzgvGdM
X-Gm-Gg: AZFdTZfdId/LdEMvfRs4PmTtcvuSoQplam5VTq6/8fYLD6oeLvRw9IQ/2arEuYKAYZx
 8pDa9QHifjxkLuZQJ67P4z1tgmrQnODjdpHHBunxdn4m5zluI4g+kT5K0fSOpExvM8YiRhbtW5K
 cYQnKQWawW4Bkqy3AAwW1h4rR8QR62fktquoKiECikKC0V7PGBjLfQkofjjuokG4QBWVLrkfD05
 mV6yOJ5Uh6AcE0K4uPcFQdqmGbsA+zGMRZiar0JjQJmpXyuOZT4evIfXLsj1qnUwDebpJu0X6DX
 wsSYGpmoV3ZVn2njIW3HmSHkpX1yVV3v94SlwLvdpaIKoGZAKB4YljKOcgKdqAQAV10V2NPhxFD
 8Fla7iCDZZB0KGUikBX09J2n6K/oSrU3f5+iKbPwollZn+tRb2ZtfYMye2PCtc9Emu0x05TN2q9
 YqYVkGoVP5t9k6cobBobanqwRScD7FjTAUFr4UOXcRRlTlQjs6vEp/x3zmuWTM3eG+SSbldZ4lf
 3embivXJeBQowBCCf37cGYStwD1LmwNodF9/WNXRRPq5toiNAsHVByMuTeRhzSoNFNiFP5He+J+
 Oa0lrUiDxvUXXsRel2Ts7je6ufMHvMIHcyoytQ08b28+UMN7aAOTASaLLKX63ew3u+vAdGrDV+S
 uTvMki+xNGEJH/CLST/PLFfhhZVJx+rcwA/Os0XhwVb2Fa/NUJoIag6vyDklz3qulsOBytc0Msk
 90gLGvC4F34ascs1G2b5TXhViZ+IH9CdOBA7Ea/5bKc2NvtyaUWYGUl5bmCd/ZOgOO8wmNjqFRX
 ro=
X-Received: by 2002:a5d:4d42:0:b0:4ef:ce41:c36f with SMTP id
 ffacd0b85a97d-4eff7c2a2bdmr31481074f8f.26.1798533969049; 
 Tue, 29 Dec 2026 00:46:09 -0800 (PST)
Received: from localhost.localdomain
 (dynamic-2a00-1028-8388-a84e-39a3-4045-ad43-8046.ipv6.o2.cz.
 [2a00:1028:8388:a84e:39a3:4045:ad43:8046])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff9fd21dasm49453733f8f.47.2026.12.29.00.46.08
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 29 Dec 2026 00:46:08 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Heiko Schocher <hs@nabladev.com>
Cc: u-boot@lists.u-boot-project.org, Bradley Morgan <bradley.morgan@linux.dev>,
 Tom Rini <trini@konsulko.com>,
 =?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>,
 =?UTF-8?q?Marek=20Moj=C3=ADk?= <marek.mojik@nic.cz>,
 Peng Fan <peng.fan@nxp.com>, Priyanka Jain <priyanka.jain@nxp.com>,
 Qiang Zhao <qiang.zhao@nxp.com>, Shengzhou Liu <Shengzhou.Liu@nxp.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 Mario Six <mario.six@gdsys.cc>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Holger Brunck <holger.brunck@hitachienergy.com>,
 Simon Glass <sjg@chromium.org>
Subject: Re: [PATCH v4 13/13] board: CZ.NIC: turris_1x: Fix up MACs and serial
 number from OTP
Date: Tue, 29 Dec 2026 09:46:07 +0100
Message-ID: <20261229084607.10644-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <07dd84d7-dc08-6c93-c3ad-7e864ed5a2bb@nabladev.com>
References: <20261119133310.22732-1-pepe.schlehofer@gmail.com>
 <20261216083508.51959-1-pepe.schlehofer@gmail.com>
 <20261216083508.51959-14-pepe.schlehofer@gmail.com>
 <07dd84d7-dc08-6c93-c3ad-7e864ed5a2bb@nabladev.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Heiko,

On 17.12.26 08:35, Heiko Schocher wrote:
> why adding this in nxp board too? Do you have one?

No, I only have the Turris 1.x. It is based on the P2020RDB-PC-A design
and already builds p1_p2_rdb_pc.c from board/nxp, so its
ft_board_setup() is the one in that file.

> For me this sounds wrong to have dependencies between boards
> from different vendors... Is board/CZ.NIC compiled when the
> nxp board is builded? My feeling is, you should try to
> move the common parts (if possible) to arch/powerpc/cpu/mpc85xx/
> so it could be used on other mpc85xx boards too..

It is not. The NXP boards only get an empty weak function, the same way
as p1_p2_rdb_pc_fix_fdt_model() next to it. Moving the common code would
change the NXP boards too and I cannot test those, so I would rather not
do it in this series.

> .... please add a new line here, or move the printf
> to turris_atsha_otp_init_mac_addresses(), thanks!

I will add the new line.

Bradley, Marek Mojík, who maintains the Turris 1.x, has reviewed this
patch. Patches 1 to 12 do not need it, so if it takes more time, you can
take those first.

Josef
