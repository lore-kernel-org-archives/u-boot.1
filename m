Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 897F9606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:34:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=uW2WeS3v;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kuuSl1fW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6435C8229D;
	Thu, 17 Dec 2026 13:34:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZMbcM-ynDL8a; Thu, 17 Dec 2026 13:34:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8C2EE8232B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514475;
	b=ahu3FboZ/BqD+LZyZI6fj7P5JcWL87uEDvZvTVyYK9Lf1AxZl9Dmq7DyXzgc3rJMi/4+
	 oazNZ/VellThjSqUy3EMrRWfrabnBG22K62awvweUYzUKcpIr/3mN9qDEUj7DQvijlymb
	 uYArf1qaj253picTsO0X3usprNpp10ZoJW724D3pVNsRImEwO7v0jR1YCNovyBpRgUXPk
	 1vKqZ/juBQtyFbmWGwxDqHZiF+RFfsw1PmiadD3lEwUkL5WEydvutC/jyePlh1Dj9YDX2
	 GtBcARHzE5zsHEhiKsXR47GScMV0ZPsGT5IMKqX3O0TAIJvF1jMsOB/lIwn2TNCVnUg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514475;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Sbi92Hnk7hU7ciJOhXQTnQpLkzXCRvbK1uBL+/bCqSE=;
	b=IyJo4kXgalyt3JTs9TubjEyQpA/ciNZx8P1lMMqej4FpkYHVVDLA8E+eHhv4Sua4YPsS
	 pNUqxfQf/ogtusnFDCxPdonSpK4ws5uUFPtdWlk/89M6wwCm/Q6hdm8su97EgGACnP86l
	 pWNxlgi6jAmyhaGMTOuLTiwSHFY7dKyl5sUQF7oFELxm7EENKBC18fXDHlx2VcLquCyYZ
	 kWSQw5gi6NNhRk7QwFvhkMVsLNLITJl0Fduq26Du8uokppnXsbCdTtivoq9W3qX3PvwQm
	 1DoSYnpGGmz93l/i0akpqdM3z2NmEg/shwZFD79fRiKfWTI1i+g+AfIJarKtiCsDYiA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514475;
	bh=Sbi92Hnk7hU7ciJOhXQTnQpLkzXCRvbK1uBL+/bCqSE=;
	h=From:Date:Subject:To:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=uW2WeS3vaaXZP2VuwoGlLGCkZm/O2fcgFBwTLbMYDgqzYeZ5jXrHrAmDwDblhq0gu
	 d7jDkHVa4JGvDeKK4Hr5lWePTbotZxBPCi78382MNOIBrM3j+/C/lmgq9BWsZWQR7B
	 J8pmynUqhZPd1ib+VJBUqa0ckzbah5dIbq66VSzImqzxqt3IlP2OxqLoKjgxVvLWN3
	 iqv31x5CxE0S8jUCmMjjgoJhh30J258rRJf4sqL7/7BIOy1j7bcKZsLuLRhSasJGn5
	 n2rgWWJxzeA42NsZGgopkXR4oaBSrfcqWuWslNx1Zx6RcQo+H/fEPHf7U7LEWBLEx4
	 FYvFw65HPic1g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8C2EE8232B;
	Thu, 17 Dec 2026 13:34:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8A3D9D7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:40:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7038040712
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:40:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SIWF7m3b2Ggk for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 10:40:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6901D406F4
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::f2e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::f2e; helo=mail-qv1-xf2e.google.com;
 envelope-from=jeremy.bezairie@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=kuuSl1fW
Received: from mail-qv1-xf2e.google.com (mail-qv1-xf2e.google.com
 [IPv6:2607:f8b0:4864:20::f2e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6901D406F4
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:40:24 +0000 (UTC)
Received: by mail-qv1-xf2e.google.com with SMTP id
 6a1803df08f44-921e7e4b493so6807636d6.1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 02:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797504023; x=1798108823;
 darn=lists.u-boot-project.org; 
 h=content-type:to:subject:message-id:date:from:mime-version:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Sbi92Hnk7hU7ciJOhXQTnQpLkzXCRvbK1uBL+/bCqSE=;
 b=kuuSl1fWvzNb1ggsvTPwlS09+rS56+c7+Xxa37mrP5FqYXXR82lTw8W90NST2eZFWn
 qoea6fpkm5PFBjMoedHt0Hp0+rwBg3qEkLEiVp4w/1+s5tbg+QaTqVTa1uYwB3leMjoO
 Du7/k1IbYNEThTHdHwKsR2MnOM3NViP7+RQglKTeM7zpTw8FmZkmPel5zneAKtdFi68W
 LhlvtODqiSc/Z96MXk6rHU/cidKB2ccFtOzqh/kgjJdpxG53jKjVEQ2WSkUdyiz8KRi7
 vwpUeihN8f682KW9ZXZgQhujrchmsna7QrZc7+xOgMNRjhpZdANsGkJGcI+fYl1/aOqD
 JrpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797504023; x=1798108823;
 h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Sbi92Hnk7hU7ciJOhXQTnQpLkzXCRvbK1uBL+/bCqSE=;
 b=jJ9UnNmRWLC2j0uglxPJl2xwZnlgdy+KhLs7Fcs/vzA43l3YTUt6/vWzxLjtHzWlou
 Ebauf0XKBhLrRTfjQdnIqyHcQxc0cOC1egl1vKqLdwL3s7TYo33/b51ggQ90Brr9eikT
 rgKRYjRDiwt7Pe/hU9FEUl8jmqJUOTHK+BOlQd0kh+Nt3JEGa1IA/rpFUE5WP4hAMBSf
 8KN1H31skEDeTy+LDK2Dh2poYbVMi73e2jGwqFzyFbjHlzU30ymxUxL9Ew5b4SgJh5u5
 kBOvtGt9mPw6xomHMEKOMOPTgOfgMWThwu+fFuRBxRw2+UD/cZs7EwteGAjwjAdzjz7u
 eBmg==
X-Gm-Message-State: AB4q+uE8xpkXUOYUJSYequWAYLv+y9ZLjgj7mMJlwmCqRqYtbSx/Asee
 1VFnysvvHt7pVvbrGX6aOKSwQ5YDCNnw81L8DKsHPNhzxXyhwjN+StpTDcTbSfbb3BBqRLAnkeX
 tcrafKAobM7EZpBG1Kzl6LEQqGD9uOdsxVpgp3dQ=
X-Gm-Gg: AZFdTZfYqJLF50qseBC4LQRYza4HrnATTKWYh5W4yBqsKUv30eI56C1QwOmLSiuQtap
 tOlAtAsHCYb6E7sMM52t4XPLPtUuOgS5T8QgQnI0+8jNzfOAO7ou2ixpUvLxZz+DdlNgCs2VgRi
 iXB9KQ/s62EvVD7o3HvBxYrJMeDyA2zReJn1qO1OFtB5O0T+EVAHf4xD+rgKSrV74PoetuCMYlI
 oSBuK5cvT8tTWMevSFap7+RTwzf5xqRzr/JS/aGMT9zl2E56D/i0aUoaJ2sHSTKjZHPMY1mlGxS
 1AMUBS/siOA7V5wapRi8s0fcVswxDB/0lWLccL4lInRVI2n8SlqwcCKNZL6ndcBUAU1h9Pc+t6o
 rR2CMkZGt4vSsp7eqvlYzjQxv5KQ0pImxIwuM9AqxjyAYH2YEwV56ELfwh3tLs080nryybmuEuh
 OdgmGgq+W2CSzADor2cz8i1SOwusYgtd40ORCr04xavcUd2Mpr2F/nTrV+/vpEweOtN6LI1CsBm
 sKmFOk+flDZDQVyXOZePlbM
X-Received: by 2002:a05:6214:53ca:b0:924:3f41:e319 with SMTP id
 6a1803df08f44-924533bcea8mr26026586d6.57.1797504022635; Thu, 17 Dec 2026
 02:40:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: =?UTF-8?B?SsOpcsOpbXkgQsOpemFpcmll?= <jeremy.bezairie@gmail.com>
Date: Thu, 17 Dec 2026 10:40:11 +0000
X-Gm-Features: Aa3M54r4kFuxsTAsxe2XdiTA-VXalyB1I3_SGT1OPUH6jXnGPbR8w4dlek55Wh4
Message-ID: <CAMdxF8Bt5ht_Ao8aXjqJP_FGfJZbECtf-dnWaqPvhC5QYFwJPg@mail.gmail.com>
Subject: Feature request: F2FS support
To: u-boot@lists.u-boot-project.org
Content-Type: multipart/alternative; boundary="000000000000c068830662d20492"
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:34:24 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-0.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000c068830662d20492
Content-Type: text/plain; charset="UTF-8"

Hi

Googling "u-boot f2fs" I only found
https://u-boot.denx.narkive.com/hZVrGP3R/f2fs-support .

I want U-Boot able to boot a F2FS partition, within /efi/boot/bootaa64.efi .

btw for the PC I tried: https://forums.debian.net/viewtopic.php?t=160930 ,
https://www.bios-mods.com/forum/Thread-Support-of-F2FS-on-BIOS-UEFI ,
https://www.reddit.com/r/pcmasterrace/comments/1r2mmby/support_of_f2fs_on_bios_uefi/
.

--000000000000c068830662d20492
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hi</div><div><br></div>Googling &quot;u-boot f2fs&quo=
t; I only found=C2=A0<a href=3D"https://u-boot.denx.narkive.com/hZVrGP3R/f2=
fs-support">https://u-boot.denx.narkive.com/hZVrGP3R/f2fs-support</a> .<div=
><br></div><div>I want U-Boot able to boot a F2FS partition, within /efi/bo=
ot/bootaa64.efi .</div><div><br></div><div>btw for the PC I tried:=C2=A0<a =
href=3D"https://forums.debian.net/viewtopic.php?t=3D160930">https://forums.=
debian.net/viewtopic.php?t=3D160930</a> ,=C2=A0<a href=3D"https://www.bios-=
mods.com/forum/Thread-Support-of-F2FS-on-BIOS-UEFI">https://www.bios-mods.c=
om/forum/Thread-Support-of-F2FS-on-BIOS-UEFI</a> ,=C2=A0<a href=3D"https://=
www.reddit.com/r/pcmasterrace/comments/1r2mmby/support_of_f2fs_on_bios_uefi=
/">https://www.reddit.com/r/pcmasterrace/comments/1r2mmby/support_of_f2fs_o=
n_bios_uefi/</a> .</div></div>

--000000000000c068830662d20492--
