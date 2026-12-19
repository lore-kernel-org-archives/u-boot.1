Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D43E606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 14:11:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tv8rcX4n;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=YS+UMS7k
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 29E17410A5;
	Sat, 19 Dec 2026 14:11:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KwoeChXi6bab; Sat, 19 Dec 2026 14:11:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 655AD40E53
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797689472;
	b=BsmM8b4WDunAl0O5n8QmPA0Vqph2sjPfXKqnbOqBL0HSoxCtGc5Y6Nfme9YYidlFY8cL
	 jKiU6N7+cZlogMiP36pO1V69mfFcUOWsEZg6VADCIf4gdNmWk0jJ6btD232XwxQdXm5K1
	 l6uPaNdgFxLFWnFYFzKrgUm4XHfi9YbL0Z8GI4faiE+V3Ctj0CiOFZfuWOtIn8omuKR+v
	 tVyfSU/HrQ50AqJfF2BwdTzYnt2R0MHUylSkPE5XrG60/bUAQyVBt0pbDzBQ1Bb9YKYgO
	 bUbZVnSqlGCOgFgo/funQHsgMwjwSi8QB0a0CRAYhzyIgnr75vRhH5QbcxgWP6uD7Gg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797689472;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=4SEpHHDTuym1XVhBKH37o69Nh/ZvJCdv+LKkmsjgWZM=;
	b=ij7iHCRZPfJTltgsb6m8t3qMpeGzGva18ASD/11YWXOW9CvWpUOFVTqOIoHuFbCainzz
	 7QQYZ0Lh/UHz8Tljegjvr4bh/Xjcat31XAeB2mclSbDuv4PZl0/fthJhETtqDtNu5jmC7
	 mJkgd+1QfbWBISvMsUp7q5d5bRsd6cE7ZslX8hVlcWYRGlwl2YMFIYh5LHTDwQ6bQyiDa
	 xlCWMCk7U/VIM9hZuXW2N7IxxUy+Levx+60iiSNGURTgpwbopOSpTbI1fSrHHLNbe0pyo
	 9hldxRz18arDH5K0dKeBAaDqJzwSSb0jKRger7tpxYazrVBCLSzXeMBSBknw4/aBUNQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797689472;
	bh=4SEpHHDTuym1XVhBKH37o69Nh/ZvJCdv+LKkmsjgWZM=;
	h=From:To:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tv8rcX4nJyQW9iVOp0L6ZEGkvu+PF2ZC5MkfI9wmVHmOWm7rm+dKGR66lL9KF9HWK
	 smd6juNraXzRutaxaOXpQ/jYlPM4zvNp6EG7Pc4kyiHPY8wIlF1wO/u8YYPEc6JY9R
	 6h91o7ydX6Ou2Albsx7/nch226a5gSjY365lPilE6crEMTK1W7Uw71zu+6IWdsBcvT
	 3y3w+AJhoZYg07JAvSEw8QoFgoLqKt0O1rB4aWkkI/FT8NuV/KcI8xgbjToDpZdpCN
	 Wa/47xHkXGkQb1lyAE8r37BFmpLixhfOnUR7TlVyA2ju4rsBN1QhaNIdC+4xhRAziy
	 xjqQCaQ5cmCFg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 655AD40E53;
	Sat, 19 Dec 2026 14:11:12 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6337EF3
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 11:43:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 54D9960661
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 11:43:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ReVAjDY78oCb for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 11:43:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EB1CB6065D
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.122
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.122;
 helo=smtp-relay-internal-0.canonical.com;
 envelope-from=aristo.chen@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=YS+UMS7k
Received: from smtp-relay-internal-0.canonical.com
 (smtp-relay-internal-0.canonical.com [185.125.188.122])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EB1CB6065D
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 11:43:31 +0000 (UTC)
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com
 [209.85.210.199])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 913AC3F31C
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 11:43:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1797680609;
 bh=4SEpHHDTuym1XVhBKH37o69Nh/ZvJCdv+LKkmsjgWZM=;
 h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
 MIME-Version;
 b=YS+UMS7kqeXxIxb8yvb3oYkg9gyz3Fzw9daf8w9E3fBb/LLbY7fkVZLWhh8wa+GnJ
 bAiAO17iCzzAC66S6nrRsMU94NCBey2vKLlJhpLZ41EiN3LfnLO9f4pK7qFg+mxvLC
 5HTEKXnhYagepSOkqh7kUL4UxthgKPLG5jIvpNIrS/kOXJui1UyysP2ZbtnRQvygub
 UAlSasOtiv+7tCaXqbYr7mhDBFPTsTXExFl5DieVy0+Kg4E877sBVEwR0DcKo/lp8w
 CiCVDN5v8ZfTp/5p8DJUOjSUx8bwse+ZfoBo2kYxBTOcV+KXu90own/oQ+F9eAjCOs
 DuHoUfSABbjbfzsXNFs5424RJZPZcusYnAsOPkX8z7+xB0mx1Ews8bQOi3Accl85Ud
 TA6Olt2qdIA3NM2xe3vVa9vEr5hSAd2AqaIroOA9q3SRpH1FcfE5R2rMT9wd8oR2+g
 4LJMGucajY14fIsEE5uMNgU2KWE4Df1qCd1Rj9sHWMyfXmW68xQGN08trWPG0XgJAT
 77m46n98svCrkZLv6KR6nPa7533wfaa4OKFOrkWw67191LR4V75ys1jPRltSm+03QZ
 /5hDXGbutB9MOkcd21qZGq9iXAj2fJZSCFxcjQPH+s0yzvg2O/Lim/QphzW1bt1Ims
 MFOTows7jhkiOCQwuB3NWrM0=
Received: by mail-pf1-f199.google.com with SMTP id
 d2e1a72fcca58-8b930598cf0so3943220b3a.1
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 03:43:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797680608; x=1798285408;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=4SEpHHDTuym1XVhBKH37o69Nh/ZvJCdv+LKkmsjgWZM=;
 b=BT/CDp3kRe+eK2u041XjvQzEppXT8AH7tMzO6gl2G79yYW6EsgFKV5f2QMWrNz2gMK
 MNJodIFEge0cXSIGpxY+Dec05nd53pzazc95RPhYvpVS0cVu5fMhssnnnSAIy031yzlc
 UjgcDE2Wrh+blBNjpD+oZmrFZQXPRF/Q8e4xnbviDSltvyROzosLevF1ADosYTMpXRyZ
 3TQkESltPIIjtH56MQQ0Q31+MkgBEJC/LHS6w93GEPXhciWesLHnOAOXkPD+U0ok8HTe
 lJ16B7fnZP0YrNqEQaZHdB0C8J8Kkb5HbtQSx87kdsRgzuRH/PHshZBYookAABtAgCUH
 hARQ==
X-Gm-Message-State: AB4q+uGZ5eKdwOVVx6b92i8DjtKjU8KOUdF2YMV1qopylnNZZBSfJAFV
 KiPp73X4zUF/CpEr4Kuy6HqEw0G+w9OVnw2OJ9dGrShNm7OAoV9SIu2EZJ3uDUpOgqTpHWVvwWo
 Jc348/pFvHKrlFOqtSfk+t/kglmE/Niuloa/WR++Rx9kC22nBCt6zJDqKhJ/NtXU6yEfUBW2riA
 F7XFX2xa8cziSsJe9bvw==
X-Gm-Gg: AZFdTZfTHCQWMm5PuhBrgBVc2AAlANyeKMk6UyTXx86XgRgR1+JcVNrD/gUGZEkt2md
 aTiPPMX9eZh1jBDbp5j76TPxPpyQlE7V7LjxL3UoPytCvmk7gTCtT4XHnavFnyTAoxKu9uIL55u
 RZ8cXQUM+qamoLY6KesMwRxhOQYV+sqkm4pbHSBDYvLTUPAxYi56ih4NXR14GPaGcKriGqzTArk
 sbQ+pnan9O5MtNmFqfdqThQKz+pG8vwVztV6h2hSCoVA7JYzngK0vNrsOc58Rb685z4x6bOKBBE
 CGv6QX9418/Td87xNdKj4ObmX5ncbRjuUOlPXGvO04Yz/xa7kpN39Z3tyrvdFPf02h21jcztFqG
 SK4nlrjXOryTksApTiGtUA3YAro4ziO75HC0Cp6zDYjtnmxEWLVnL+Y/j+eyfGf2R/osm7fy8Ux
 OpsFTlBUFZnC9/ApoM361dRol0kFKbOTjDxo4NMpQayOqzc137GnbQiql6/2BfG7Uvv6etnhuv
X-Received: by 2002:a05:6a00:3011:b0:8e4:4784:d8bd with SMTP id
 d2e1a72fcca58-8f246d629f6mr923784b3a.14.1797680607679; 
 Sat, 19 Dec 2026 03:43:27 -0800 (PST)
X-Received: by 2002:a05:6a00:3011:b0:8e4:4784:d8bd with SMTP id
 d2e1a72fcca58-8f246d629f6mr923776b3a.14.1797680607275; 
 Sat, 19 Dec 2026 03:43:27 -0800 (PST)
Received: from noble-uboot.lxd
 (2001-b011-3808-bd64-e8d3-c481-8210-2085.dynamic-ip6.hinet.net.
 [2001:b011:3808:bd64:e8d3:c481:8210:2085])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24625346fsm1166593b3a.27.2026.12.19.03.43.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 03:43:26 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: u-boot@lists.u-boot-project.org,
	Tom Rini <trini@konsulko.com>
Subject: Re: [PATCH v1 0/4] cmd: pstore: handle the dump records as Linux does
Date: Sat, 19 Dec 2026 11:41:17 +0000
Message-ID: <20261219114117.2336269-1-aristo.chen@canonical.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218161612.GM3263933@bill-the-cat>
References: <20261128074801.11306-1-aristo.chen@canonical.com>
 <20261217221928.GA1236623@bill-the-cat>
 <20261217223612.GI3263933@bill-the-cat>
 <20261218072806.869652-1-aristo.chen@canonical.com>
 <20261218161612.GM3263933@bill-the-cat>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 19 Dec 2026 14:10:37 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

On Fri, Dec 18, 2026 at 10:16:12AM -0600, Tom Rini wrote:
> On Fri, Dec 18, 2026 at 07:28:06AM +0000, Aristo Chen wrote:

[...]

> > The same limit gives the same timeout on my x86 machine.
>
> Ah, OK, thanks. And I wonder if there's not something to do to speed up
> the graphics? The CI runners aren't M4-speed, but that does seem slower
> than expected.

There is. On my x86 machine, most of the time goes into copying the
frame buffer again and again, and little into drawing the text. With
CONFIG_VIDEO_COPY, which sandbox enables and sandbox64 does not,
video_sync() copies the damaged area to the copy framebuffer on every
call, but it only clears the damage when the sync is not rate limited.
So within the 300 ms of CONFIG_VIDEO_SYNC_MS the damaged area only
grows, and once the console has scrolled, each character that pstore
display prints with putc() copies nearly the whole frame buffer again,
which is 2 MiB.

It came with 70dfd674782a ("video: Use VIDEO_DAMAGE for VIDEO_COPY"), in
v2025.07. On my x86 machine, "pstore display" of the three sample
records of test_pstore.py takes 0.26 s to 0.39 s on the commit before
it, 3.4 s to 3.8 s on it and 3.4 s to 4.0 s on main.

With a second bounding box for what is not copied yet, it takes 0.20 s
to 0.25 s. The four in-tree tests of my last mail, again on the M4 with
the container limited to half a CPU, in the CI image of next:

                                           main   with the change
  test_pstore_display_all_records       12.98 s            0.39 s
  test_pstore_display_one_record         4.80 s            0.19 s
  test_pstore_cut_dump_header            4.41 s            0.21 s
  test_pstore_zone_layout               19.12 s            0.69 s

I will send the change as a separate patch, as it is not tied to this
series.

Thanks,
Aristo
