Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B790A606A32F
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 14:47:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ekogfARU;
	dkim=pass (2048-bit key, unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lKKfrr4y
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9210880F83;
	Tue,  8 Dec 2026 14:47:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MioZvUhoXg-9; Tue,  8 Dec 2026 14:47:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 969DA80F50
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796741256;
	b=teLj8krVN6V8WFInzrbEDT8HNewObfSuh57UMTmGxVHAtqC++VOcUFRX/Os8kHh2nuoN
	 lSgIEfmIafnKq12p35Cd+guk78/yDDaMLE+8c+m35x5qVaYmF5TMctPwsjMidDjkTA8uT
	 T7ZNwZh4BQT5tkGdV5Mjms+hxHnmfy/y/mgaHJqcOyAeZ0NkwfHa47cH56MhkjQKyXGkK
	 KrsVG/PwgPy2t0StsmzyR7L2aelhEognVjyraxIndqGNPI3H5xMZAPoxngBkzseUbTZ2a
	 jCZXln7nrGyMmUVy9SMQ9BEq+6g0C5QKUzPMqS3vjvdiBJ09jLhR4BHDgkZ/3aysoPA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796741256;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=md6YohsRe0sscbab6Wc7VDIi9pnVIH0mRs7GwzpMjIY=;
	b=lW4s5W8+8cvjqKzf3CyWgVkuAYmu69ZlfJJfG1DnQL/CMPw2G1f7H480ekfAU2YAZwBo
	 69qLuaFJjiXHUEcD/BV4R4VggXC+wzZzESNfeNF34nUKSxQbBI45lBlqIfQFoygIH0HGf
	 3n8UYXCB0fc5BbQ0Lx1lMBd0zZTzYpy8C7STfY/NiRfSBn7lKTJvIuHz6hiDjb2u5LiXG
	 esRfjjZsfDeE8fsLq+z4dAJwDez/2mr/fX/DuNB2YZxRCfHmql5lB4zjfrBoNEpzuYdOn
	 cFtonLu6gDCUu5HH3aWkdtcW3LgGK3WHTHGcFjVsjqihzdkQ3M/Qej217KIrSbft9jA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796741256;
	bh=md6YohsRe0sscbab6Wc7VDIi9pnVIH0mRs7GwzpMjIY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ekogfARUjOKn1FG759cD0ZpFDWFEXJvGpWkSuIi+q8ihcYGb1nwceeRZqBgSlZQ6t
	 U4lDEckAVMSHbtoxRK8xz5BRJc2B7rBvqiCxhjtF1piIZqdpHmtwV1HscKBJLmf8QK
	 MDod75P8sA3ErzEds1QRy+e8kUAWt1+lj3wIWt+rRvemKzMFtB9pbLvDFCeLBuGmsP
	 0TGotxP4+jMJWwW+A0+KHDdYYcjSIxPCrWjlmlTf06WWdgME/5wo+t6WJnvuT54k0g
	 5I1CvdoAJ63cc44s3h99jmqurCjKGd1bQaaqrGytswMHwK+eM7A9EHK7oHhxBq7j3i
	 hjU92i1Mnby0A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 969DA80F50;
	Tue,  8 Dec 2026 14:47:36 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 76773317
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 14:47:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5C61F4065C
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 14:47:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pi-jFmAOKoBq for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 14:47:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 873A740656
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::434"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=lKKfrr4y
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com
 [IPv6:2a00:1450:4864:20::434])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 873A740656
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 14:47:33 +0000 (UTC)
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-4a42b34e930so3745513f8f.2
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 06:47:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796741252; x=1797346052;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=md6YohsRe0sscbab6Wc7VDIi9pnVIH0mRs7GwzpMjIY=;
 b=lKKfrr4ycAr5uCAILHaMNOhHMfp3aY5NSRNywjjnr0+KIU+tiucyv5/vnE3HaMrV/D
 AAqwWlBJI27BK/rM+9xrE33Sc9KLbZbyc2NtcOU1cDxFvM93IJ91fb53ArG7PQKaxzSj
 VjVGpV3uWq6b1UX2+XZUGa54AOpAgRLUaS9eOENS70Tfd2Tgl+pUoEugAKEWprI+/hSN
 iGaPIXEUmHdEXj68bIwG6Xs6M9k3oWsQ3oigLOfnb4q+ZJnU/cDhdEReSJo9LmwtVRNE
 xHL4MSA/revZaraEm6JQkopI0hMEqb63iu2Sua3EFdpinw5QtAGhDSnJZdm0SumY/agY
 te5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796741252; x=1797346052;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=md6YohsRe0sscbab6Wc7VDIi9pnVIH0mRs7GwzpMjIY=;
 b=Z2DaVNzJDQFi6wAd6U98210XUDbZXLyhVL/7JVR+QebpcvRQ7A5d/UWZsyKivDy7A2
 923gd4DhEENDYWevnbWci63lycN5KkU2g/dyeCgKO0PMAS8+osopWGLs1TIWsBsXtmNp
 KthOe42UvL0STF0ifCWLju55qvwT3ImImz0SiRn2Z1saEcbDkY2uRa62yHdPWOqrvDwA
 kO1E+EvpP0FrPIOp2n0CloOcKyEmtInj0EBECVZLlYE4ALKggnbXDgbqk9jlpa2mxEXe
 yietC6WQBQ1+lj8L+P+kYGVdiTpBzvbRqGgrOteEdYvpyfsw0/TLOSMtLT/X2nZZn5Iw
 /qEg==
X-Forwarded-Encrypted: i=1;
 AL+hErHfQs5JRMCD7rkH2DWxZ+KOPaQ2Mj8tG+PxZnn5fxKzYyr0opFFbk/fnhuUTbBsQOiQtr9gndI=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uH3hy+wIzB1P821ejuKhTe/yIXCxoCY+Dl13TikxnAJDtsEl3of
 e+HK6qgHDtlxTSllhZGET49rGbwSD/h7r5MgEyIPp6pGqwpXQSE5weViOMKFbKFhMcg=
X-Gm-Gg: AZFdTZeb5zBNBLjzSxIx2X05iA//L8UJzPky9glhThn9ZX1gWj7aVMnJh79+mOpB/1K
 UfYGa+B4ZQzOJIeYOd8cx7MgXaHdawflNh2aiscD09Zc9gTZ7N/xhSL5V7XSdvAbFmHJ//4iwbD
 ZJzhOTQwFrpn13CDKdhymdL5rmf8V2LWjlFS1fM2o2a6L1QWT/8P3H/br0xBQJRRs8wjoWY+7Qv
 RwDQC1wvBK3wr/MLFb3QIw7PAYNrBL7uss8Lcjm+godOPxrWNQxkCxClbcmeuIvf2D/pROeCBZj
 M6QVtW9NoEPR9jPn3clCsMUXwCxZpacdmbhnNXCMwODL+fdVkiZGyea0m+8046n5OakOgP8nCwz
 CKShGWoJZSqhs33OKVXyWilv8gW7ZcFlch2s3kIKGB2K9LVeg6kgFKMNaoBHWxJIZrHZtcALG2j
 9rvnlzXJdooIO+iJbxtbOmcDyLkN5N9BW6YomyGiu080Zsp7PJi5BEHuj+GMOQEMQNCvme8814W
 dukK7knlmku/l5/OBjRHOU52y8w6HXnU2xhkeqEiyVGMPRLVHOBw9G6Ssqff+ozufijm4x1OFNS
 nWS6ZUZBWvnH/Gn2giZRnbksJUonxSOKsp4MvIEdhoaBaW1o3qs=
X-Received: by 2002:a05:6000:3c5:b0:491:6a7:b4ac with SMTP id
 ffacd0b85a97d-4d1ec7292dcmr24669282f8f.56.1796741251624; 
 Tue, 08 Dec 2026 06:47:31 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d16e0b0c00sm25093420f8f.5.2026.12.08.06.47.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 06:47:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] doc: spacemit: k3: clone the k3 branch of OpenSBI
From: Guillaume La Roque <glaroque@baylibre.com>
To: Julien Stephan <jstephan@baylibre.com>
Cc: Hung-Chun Tseng <alan.tseng.cs@gmail.com>, E Shattow <e@freeshell.de>, 
 Yixun Lan <dlan@kernel.org>, u-boot-spacemit@groups.io, 
 u-boot@lists.u-boot-project.org, Eric Chung <eric.chung@riscstar.com>, 
 Huan Zhou <pericycle.cc@gmail.com>, Tom Rini <trini@konsulko.com>, 
 Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <20261208-doc-k3-fix-opensbi-clone-branch-v1-1-b5d702bb1bab@baylibre.com>
References: <20261208-doc-k3-fix-opensbi-clone-branch-v1-1-b5d702bb1bab@baylibre.com>
Date: Tue, 08 Dec 2026 15:47:28 +0100
Message-Id: <179674124882.180397.13331600891740227680.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796741250; l=453;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=uraLP+8XqUKI01rJVolnkNT7JEmQJ4n+Aqw9edfYWTc=;
 b=MBCqSH7GsP1lB97Lpb+fPJENCBOYyeCO6JOTzrhNZr9hhKzrnKwvo5zkz7TYntSPkpw8gPXvd
 6etSx0LPWmMADKJ1SBPlURiK7yIzgMQkgA2Tn4MvQgEl+R+U8yh9y/s
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 08 Dec 2026 11:05:48 +0100, Julien Stephan <jstephan@baylibre.com> wrote:
> The K3 support in the SpacemiT OpenSBI fork lives on the k3 branch,
> while the default master branch only carries K1 code. Following the
> current instructions builds an OpenSBI without K3 support.
> 
> Clone the k3 branch explicitly.
> 
> 
> [...]

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>

-- 
Guillaume La Roque <glaroque@baylibre.com>
