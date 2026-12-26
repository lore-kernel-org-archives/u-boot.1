Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9D5F606A31A
	for <u-boot@archiver.kernel.org>; Sat, 26 Dec 2026 04:42:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mCMXRBIb;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PPDX4C/K
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 47A8360628;
	Sat, 26 Dec 2026 04:42:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tKqy2qqul7Wp; Sat, 26 Dec 2026 04:42:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 62D9260601
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798260169;
	b=OlfUa1BRtzGVP+Cdr+mSWqJehaWy/VoAfM3SwjIl1Zmzxl+nPYeH1pOZLRcAbfyxALm/
	 h+mA/u844w5AZpjtwrM/VLGDoGJNsVcm5dpROydULEUE3llBYKtCbfwexronbawL3xVM1
	 6ZcIFpgd7c2Ln2AVD8HXReETYXn8cPaKD9RZB0boPBf5kyTBAqLdzRFI5t5WH1rEztSey
	 rP7FKlgz5k543ZF1ZOwBwZHX86N8XM4TsjYZO8r+sBW9yJ0BEQBanxqYQkuCUMYHkYQB4
	 9PRfSsV3Y3WUUco8a9tCZZ7cO1Yyil0k9HjA8RdAWrEY3TgnthyvwCUD9ZlH+TK5eBA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798260169;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=1DP7lhUZVjLsj56dPLcJ4oRb7Yq/dPKtSvTG5tnaphY=;
	b=PMVr9nttEkDOGi3MqaXjmmWkZVoYcyD+MBqZFhb2retUVKAfSi2hi/towqNy2R213fA9
	 dUlc8jZAgJWQnBCbm9dQ7AvKqCe1d+SE1gpcAoT4+IaT7p3Pb1wzOcX5w/i4F8oLn1ey6
	 r7A/kALoaTt5VDQHVbgXdLtmPcQEO6p/yzS2VerqlNd+X3rpa+Y7B2jyZYWhxnc8bLEdy
	 sq3Ytiso40rCaoyyHDop/ERiF7LroBqA8uiZjwSOWnxL5ZQx78uK6KnGLj/l8t8UhU9fB
	 hB/1qHIPu71uYCf0one/EWHkiN/epfHQTt0shgc9yks7DjwfurPW5t1OhODmVzyNSFQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798260169;
	bh=1DP7lhUZVjLsj56dPLcJ4oRb7Yq/dPKtSvTG5tnaphY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mCMXRBIbyWHXvLeWIUnYi/w7Hl1MVyiAJZPiGcIKuXPn56SecQdHcL8TguwA6Jq5M
	 cJLFxoLMBeequyeGS9avtxKz6jb539+sos6iOZ/SUoRDwmE6sbor0BPF9eBmS2VONt
	 EhDq6lMFLJ1buhkkpQwFP/G9lLwXNMaJtSDY6h5vPNzz7nGKyVR3wRStJmuMdM4JUj
	 V2BTWaLZgnlRL1j5yNj6kn5TkCSRlUPMPlSWTzzD7Wnt6hTF2cFD+/crerh0tj0w2G
	 lKneJZU4nvS5Ex/1Ht0IhbTybOCCv3VG0douQbV1ag3akkwmk2MPZGI0HSrmwAcbWX
	 GurDSjlywWBoA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 62D9260601;
	Sat, 26 Dec 2026 04:42:49 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5C7282FE
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 04:42:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4E43540074
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 04:42:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TAN9bbIii6zB for <u-boot@lists.u-boot-project.org>;
 Sat, 26 Dec 2026 04:42:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 8391340048
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::52c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::52c; helo=mail-pg1-x52c.google.com;
 envelope-from=alan.tseng.cs@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=PPDX4C/K
Received: from mail-pg1-x52c.google.com (mail-pg1-x52c.google.com
 [IPv6:2607:f8b0:4864:20::52c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8391340048
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 04:42:46 +0000 (UTC)
Received: by mail-pg1-x52c.google.com with SMTP id
 41be03b00d2f7-ce1ded16011so2057114a12.1
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 20:42:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798260165; x=1798864965;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1DP7lhUZVjLsj56dPLcJ4oRb7Yq/dPKtSvTG5tnaphY=;
 b=PPDX4C/KmqRaiRe0Blqz/Naar90WhQwykXs8n5+lxq60+RirLtS0TSJPgVI7RVkBlN
 ooBXTD0aY2CfK+LA5Z45Lsn5Cehd9BJaIYXzekURnQuFnu2IIL4nECjioVChkd/IhPTL
 y/oBhuta7ZMOzfVooNWQX6E51UyouOMl5O6KNvQQc487NmY8uGyLdTv52sN+ClbB8/Qd
 EPZsdMdS+e98KHr/1xpLqvsjGdBfBDQA26txi64qSt7OhO0rL5+0JT1dZJfM6fGRvixW
 /cVpSunMBqYtNNVNrAwD6yvuZRefLyTPrp6op472x+gudO+Yit8GmEIz13h1CCxzkLuO
 NK+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798260165; x=1798864965;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1DP7lhUZVjLsj56dPLcJ4oRb7Yq/dPKtSvTG5tnaphY=;
 b=UvJVrJt0Yg5rRCVmI3EjiiJ7DyzQvwZJzERWsQ2Sluq8byqzzMIn83NV0xXO585gx7
 usl5sfWRsxl785Tx34IZa7lVO+GDxf5DY5nV70FbVdmES+AJTEyO7yXTe9pB/UueoHPD
 KS41Yg2X+hrTy80bs35LMjKwvUNs7ROl+y+rCIMe9i7XazwMPwwaLmGEoKHt3l1kI36n
 dR30J1zNq/iRfLUFDSf5mau4UT8vFXh+RqwgZsVBJGTahH596lEVTkaUiVLi1q31DeGo
 c7hFREY9HGbo+nGqdIX9Hoa72jPRYhkpRjNfn/wc6FiVoUS1LZLS2WT4Ru4uft2/bius
 8aWA==
X-Forwarded-Encrypted: i=1;
 AL+hErE6k89XpGoOzKAwYde7FYIXHVVVXrhqffT+sy40pn1cnlltb3iJxNTK8rbmvLyx/C8AoeosUVU=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHjxZjDEvW2EVq0Hucv+ognS5oB05Fsi30F3wPNdNA2xFrpXLtE
 VD8mvp4F4O27R5LJwuR/z2dQwnMffhXcpJaNFVl/+A7dquQCrvuwUEMm
X-Gm-Gg: AZFdTZcA6BURccrO0gQAIiFTlEEG3MZ70Qt53v0FD0YS1VfDKQK2/790CQiVailf3UA
 V5A3G9lQNa2HitH6QZ4irjGUU5a8HJP1jn+GBqfvDjp6zLOiLpRvSZhC1/fXfmOd3/Gh+A/2L13
 k8o6Yj0jNuU0g6NdMxSRTq2InqUCEwjE0zAnuxlBqKpK3WdpP2NhHC8U4DNskJXHJXKWcBrh/p7
 0mieVegb7qZAduo1s3sJdJyBeR0ORVe2LMLVgMCrCC29gbSEG6jERl7yRMomTpVDonBDNUV+lUu
 ujHrqN7GvMOp7aJfAkKy6vkVwkyz0vV5lyfnfYDD/XFnygU3mulfGkA0NnIdxXjXzypaXHWxXDw
 QwX0DIwA7WO296s3I+nqKw0GNDDzoxVDVFTDtYqKs1AEy4w0vj0SRCNCnVbItj96BI1AcK7BiLf
 Zd9JpJ0Z08Ihvxr5dWuRrrgpBgjcQ7+1hALNuwQcXjOm72K1bqNV4eHby6A85SD/4WJCbVUmnqs
 eQh92UfhpaK4LnZ040HYt3FvmQwfHYgybSaxt79PkzJFG4NkmqT5sOlMfE9Dbb6C/CsDRJTm9sx
 zjOHG58xMsvqKJgkhNU4/WW28hCbNs2hTsoQuT5by4u4GAQsEwv9eserASLabiPNEiPEUL0NGGo
 kAwPcbkchyO3elPWQ+o614bkXHfI53G6+rjs/dSQ8lszJIRRs+LPPqPkuYERDmurwdE1J7tWpoM
 LVk5939zZxO1K0/N1WCn219io8EW8DLg==
X-Received: by 2002:a05:6a21:9190:b0:423:6335:4f6a with SMTP id
 adf61e73a8af0-430dabec778mr12751958637.10.1798260165468; 
 Fri, 25 Dec 2026 20:42:45 -0800 (PST)
Received: from alanhc-14700.tailb22ec2.ts.net
 (180-177-138-120.dynamic.kbronet.com.tw. [180.177.138.120])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce41d129e96sm16316611a12.6.2026.12.25.20.42.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 20:42:45 -0800 (PST)
From: Hung-Chun Tseng <alan.tseng.cs@gmail.com>
To: Yixun Lan <dlan@kernel.org>,
	Eric Chung <eric.chung@riscstar.com>
Cc: E Shattow <e@freeshell.de>, Tom Rini <trini@konsulko.com>,
 Leo Liang <leo.liang@sifive.com>, Tim Ouyang <tim609@andestech.com>,
 Yao Zi <me@ziyao.cc>, Guodong Xu <guodong.xu@linux.dev>,
 Raymond Mao <raymond.mao@riscstar.com>, u-boot-spacemit@groups.io,
 u-boot@lists.u-boot-project.org
Subject: Re: [PATCH v2] spacemit: k1: add Milk-V Jupiter
Date: Sat, 26 Dec 2026 12:42:40 +0800
Message-ID: <20261226044240.531354-1-alan.tseng.cs@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261226043802.525206-1-alan.tseng.cs@gmail.com>
References: <20261226043802.525206-1-alan.tseng.cs@gmail.com>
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yixun, E,

A correction to the notes in this patch and to my reply on v1 today: I
wrote that I had not sent the bootph-pre-ram nodes to Linux yet. That
is wrong, sorry for the confusion. Yixun already applied that series,
and it is now in mainline Linux:

bfce125f1a9d ("riscv: dts: spacemit: k1: mark boot-critical SoC nodes bootph-pre-ram")
bbc743e6ff16 ("riscv: dts: spacemit: mark K1 board boot devices bootph-pre-ram")

https://lore.kernel.org/all/20261024092558.143621-1-alan.tseng.cs@gmail.com/

These commits cover all the bootph-pre-ram tags in this patch. They are
not in U-Boot's dts/upstream on next yet, so v2 still needs its own
copies for now. Once dts/upstream has them, the tags can be dropped
from the u-boot.dtsi.

Yixun, is v2 fine as it is, or would you like a v3 with the note fixed?

Thanks,
Hung-Chun
