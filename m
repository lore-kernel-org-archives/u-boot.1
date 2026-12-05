Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD1D8606A322
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 15:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0S7pLE0G;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E5flARSq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A98BD60698;
	Sat,  5 Dec 2026 15:58:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gONdOt0Qo0Oy; Sat,  5 Dec 2026 15:58:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 06E1A6067B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796486310;
	b=K25pJVF8XqgsgRChO0iigJFi4COdR+fnLiHqt53tAVGlIY9F/2krB1oNgfuMg9vEoYJE
	 AtjkhV8SWvj/iXvunz0PmESsPiGMjqNNy7hLikjI6j1S3zVsW4aNZJqEd9UBR4eHVNZpZ
	 DJsIots9+fX5l0rtDdR6Ktx+eA/SqHVRU8AvzPrCqNWVLnxEXu+bAxQHNG+sT0DwOJ/I+
	 XfX1xzg4EuwUDhNf2R0JIwu24cvKrtdn4fAIFo+oulxqNHm75sS11fovHfX6veRaYiCqA
	 jKnIfYUsGzp6t1ITPrrbJcjjNOMCh6IJiBQ5wuSRfH69vbv2HrnZAR2lVRF6O3Zu/Wg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796486310;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=c7mOxEb1UPqqIkhA4AUaxnTviC4YlwDhMI7swA/6D2o=;
	b=JH5Zg5p+S0VSXYk3kORqiSd2DxzDjxnGqSfmpGub9otg1ogKjpK+nLAJv3wW2sl4oGm8
	 veE/hwO3ELfqtA+l9uxxqDs8M8jmB6SiN44I0UdlIcYMtYmqnzyBpQMscl92be+LUK4sv
	 3YM4fNiP1LM1ku31G19YmlHhJpIHiBzU1+dtBwoJxjsxdWRDYG9SRB8702eTlb6hQ9MzB
	 UZYdaO+MEuOw56+cBkhvRBUb6t3bXGpt/LtHcB6cvC0n14ftZJY1Kc8sRcmOiOAKl0toi
	 C3cVt9Bvc/xBppdm4072ptp2NPbfZF8Fh375hpSvFCQ0THl+FQJz3dEoSoYwh5q4BHw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796486310;
	bh=c7mOxEb1UPqqIkhA4AUaxnTviC4YlwDhMI7swA/6D2o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0S7pLE0GKrz743Csss9fu4agdVD35OqAwGDrun2fxR3SP08u4LE9q9gYBj493ybWN
	 asly1+n0nOfDzBjwI4n7Uj0vqnE/jn64r435Za1lsWR6NZHaHw6UizKQaVjH34wP/M
	 Ube3AivRhCarDd4FAomdSCMJ8A+Q8fyfS/3ptZvDPVYhuA8DMAmWVWwLPvZuMYBr3X
	 hhgNVLgSdLrPuH/viLvfeGxACJMH+HraW91PEm3uS1OW59tajOA4KFoU4oDqUcFoyv
	 uFnVn6/1MoA+OjZbGZjqGyYZ3B/IKkNxNNXsQvQhWei5deJDTXBnZIMkuDq8evAB0x
	 1mZQWF60EaHqQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 06E1A6067B;
	Sat,  5 Dec 2026 15:58:30 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 546599BA
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 04:45:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 38F8640EF0
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 04:45:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YKplfMWwGrti for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 04:45:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B522940EE3
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::102a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::102a; helo=mail-pj1-x102a.google.com;
 envelope-from=congthanh.ml.2509@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=E5flARSq
Received: from mail-pj1-x102a.google.com (mail-pj1-x102a.google.com
 [IPv6:2607:f8b0:4864:20::102a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B522940EE3
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 04:45:25 +0000 (UTC)
Received: by mail-pj1-x102a.google.com with SMTP id
 98e67ed59e1d1-3b59eb092f9so1146063a91.1
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 20:45:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796445925; x=1797050725;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=c7mOxEb1UPqqIkhA4AUaxnTviC4YlwDhMI7swA/6D2o=;
 b=E5flARSq50sTNSqTCswCD251D04Fg6flDtnh7BkNjIJVnRB3o0wGaIBdjMUX+mWL5x
 n1tpGnhSRXMw9/sTPrEGfolGhAu1XBI765NqjJmzlN9+8hHKt/fDwdBNJyNJrD/ZMkgJ
 HcLXfZqS/81jsW6iwmDgW1o3MNauMPw4jSMIHoNeqh7nmaHAnahj1qUKGKmPZnwXHZIR
 8py1JP409qD8HGArx0XUYr/mXCmrXQLuS7TWnKBp/0tWggpUWSO/orgWekCoDBlPeLh9
 GQtAkI51LOnHd3i1hRr187VymazUMog4uAqH2MQN+QYdJVQn2xZQieJ8XPADS4Z/NPzW
 exmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796445925; x=1797050725;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=c7mOxEb1UPqqIkhA4AUaxnTviC4YlwDhMI7swA/6D2o=;
 b=AHYwO/wwRpiSGC7CtucqjU270CCP3BwxfMk33Fq65TqaKT8Uv0GJ3ulck1anTsweHf
 ImYVbxNHBGn4GgoApJWg0g1wo87/49aaodo0K/PuyABVRj4u6gGiXDKIcbLPVBB2Lbzn
 OQj31MLw58ydG0zrodmDO7vxE7pw1MtcAE0GOvvv3+PCS7npFmrz2wpJLyX0UjFm7mHY
 jM7W2j3weC1JGxqYmtk0WjhhWULoU2F1FVI4A744if5XJQOlLuvACr53x5QjAzlTxDFl
 1+N9LeN8dITOHJeANHy4RfrT+8G+OVZZkCHHPZWQx8PBrol+SUsgcqSJd8pTA7pC+9kC
 ZecA==
X-Gm-Message-State: AB4q+uFTaOwaRYE2wOB6yLhLtHnqoeDObTugfxzLbB/S5n2RD+gpGe5/
 ftCLCL+bKMMqsAEPh9YPeM/tsTDDU8mU7Uay42AicehtiVe7qvl9IjObcEpY
X-Gm-Gg: AZFdTZeM69Td07+jswhz3BkMznvfQ3snKyFjIfNCxIG+L81vRtIZWXT67nlKQVFYgcG
 eV6R9EVN1C7+S2w/ocXfEGU+yM1Y40GEBJSd7lxXgFf44pTRF93RDK7tEos6blZ5NppFiFUNhji
 8DXSXWXkfPZ97OTHx0dszpw2wzm+13GEVWTa7H49hVtnoOazkB+A6IRT7moD/Q5Jwe2iZBRZZP5
 QiLfIiHnxHHm9AUMjxeWmJYmQHeGfgT2toshXY5OwxVoH2dSv07F0ol8k3aF11EXYDBp0Pf9m+0
 UsN8zNCEngdwHYFhflCsCFHY4zbIzyL0SLgkH42R0bjPuy+D/TyP49XbeWwLOjwKep0jFXu5SRc
 PsFEInCXdXJBANyjEbPqkvU7WIbZ3yio93PMg77MSaUA4G/MZtzE0Iak4dy7x/icUnHYtId+1Xv
 TYcjJ3R8ajWGk1ZdqgZNw77fcMAqB/LeyupKsC2Vsw8QPBcO7REU7jQaTBRIxgCvk/Wo1VSQJ3s
 wYIqO+OcBfiTgSYeOzI29pOcGbDRT6wEo8K8hCRCrgdqJL4AI23MjB7IUeJAZn1hUNl3404R+CX
 16UXt0cMHR1H5HROjqdsFFm0zStVU0RZ3edVF3HUrQ==
X-Received: by 2002:a17:90b:1a81:b0:3a0:cca0:4a8c with SMTP id
 98e67ed59e1d1-3b5e0619681mr2314052a91.7.1796445924709; 
 Fri, 04 Dec 2026 20:45:24 -0800 (PST)
Received: from CONGTHANH ([2405:4802:703:8c30:6303:cdd7:3409:e47c])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5ddabfda4sm7210926a91.0.2026.12.04.20.45.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 20:45:24 -0800 (PST)
From: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
To: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org, Daniel Golle <daniel@makrotopia.org>,
 Quentin Schulz <u-boot@0leil.net>
Subject: Re: [RFC PATCH] boot: fit: Accept Rockchip 2017.09 signature layout
 per key
Date: Sat,  5 Dec 2026 11:45:15 +0700
Message-ID: <20261205044515.227714-1-congthanh.ml.2509@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.2
In-Reply-To: <20261204174123.GG3176972@bill-the-cat>
References: <20261204174123.GG3176972@bill-the-cat>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 05 Dec 2026 15:58:28 +0000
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

Hi Tom,

On Fri, Dec 04, 2026 at 11:41:23AM -0600, Tom Rini wrote:
> Thank you for being upfront about your LLM usage. Please look up the
> threads from when bringing some sort of compatibility for these images
> was previously discussed. The most likely best path forward is some
> intermediate migration tool.

Thanks for the quick answer. I read the March threads on the
hashed-nodes fix, "FIT: Address Secure Boot Bypass for Signed FIT
Images" and "boot: Add fit_config_get_hash_list() to build signed node
list", where the break for FITs signed the old way and the sign-images
trap came up. I see why a second layout in the verifier is not wanted.

I'm dropping this RFC. For our board I'll do the move with an
intermediate step outside mainline, so the final U-Boot stays
unmodified.

Thanks,
Thanh
