Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57548606A320
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 19:32:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=md1raTkJ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sWOuDMXl
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 30CE9406F4;
	Mon, 30 Nov 2026 19:32:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tTbQjhLGyT1f; Mon, 30 Nov 2026 19:32:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 127664070E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796067144;
	b=HQqSq8yQXVs/uCGRpgCNISpu1zUz+NpEdm/Vx39ldwd/GMm2YHkKPbm5VTAfUTlkvHjn
	 TrHSypgNyNtVIQXBU2/U4uZK0+dV9tAeYT14wVtqm1MbZXxUI0q910LNvitRWnRdcoro9
	 Y76mb+vqKEXW8rzGNTqsNfZZPE5RLkU7DGMhXaFqxG4WqEGAMonG69HqyT0psGMK3+v4T
	 xQQ29Q43lW62w9mch9MtUZrgA3Um8La1FCOLZXDOPwyhdNqyWl+2GiuaabWK6wZJtKtN6
	 Vo2B+oWHoo27a1mp7eKq20HS1pLgPg8sQgtDE7uzK84mJzLFbadKsSL6U2riouOTh2g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796067144;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-Envelope-To:
	 DKIM-Signature:X-Envelope-To:Received:X-Mizu-Trace-ID:X-Migadu-Flow:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=xegunc6JLCS5mVUksE5x7/pdWJ92YZb95ou28GFVCWE=;
	b=XAgTdD1uNBNok0m6nRSJQZfIQ52JsIEIe3PgxpkHBjvuBalTAo4msuLhWS/hsUMSuCtQ
	 bx/3eUJnQOidNaKoUycGH4RiDGtI4CLhxH9nmDCfH7E/AjzZfjpxsaPOXalyx2clh5ow2
	 +G6FepXkyVaKZetg3B0n0K9i8vg7lu/KxtDL+79zh75NgrWAOOcqOiJeHO9Ugxy73NYgf
	 8yly3ur2kC4R/pTE7fz+sgVR1Wladfp8Ma5ITMfrAr1Q51Ec+LHv1U3VlCtICspKuqNtW
	 XeGPo57bvqGVu5moSlc4hEUggfzU/9ipIxCwWLzzqGQwBKMlJPmUW+1i7s1N1sU4oaw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796067144;
	bh=xegunc6JLCS5mVUksE5x7/pdWJ92YZb95ou28GFVCWE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=md1raTkJXSyyCTIuG7Bwi3pyBrwrZdqa0uAcj8stUSMpG5txLtnXqLFR1gu7iPfZH
	 K0mLA4OMtrwnuxG3IGY1HvSwXD0q+RwGbrQMIv4l/4EChvWHhB3aDvmcEAcqMo8PiP
	 K0opOFFKuP3GCJxSz1K0GzXGQ9GnJkQA9p2wcL+p1gxso9FoqKnL+yFwZXSC1trOgV
	 62Mcll4m7kLdqb80sEvX7iOuTjfi9qIJ9JVjTqnhBVtM3FNTGZ/tEi+JRJhBWZn+tv
	 U3zwgr6hUeAN/uS/5kGV9v3h30zBRE9ax3pWYfCl+sv97R0/qyb3wBlYXpbutapL0i
	 +Q373LBmRf2Iw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 127664070E;
	Mon, 30 Nov 2026 19:32:24 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8D444158
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 19:32:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 73A3780E6D
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 19:32:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jGoCxl9QOo4j for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 19:32:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A9D5480E59
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:41d0:1004:224b::c7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:41d0:1004:224b::c7; helo=mta0.migadu.com;
 envelope-from=bradley.morgan@linux.dev; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=sWOuDMXl
Received: from mta0.migadu.com (out-199.mta0.migadu.com
 [IPv6:2001:41d0:1004:224b::c7])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A9D5480E59
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 19:32:17 +0000 (UTC)
X-Envelope-To: u-boot@lists.u-boot-project.org
DKIM-Signature: a=rsa-sha256; bh=csNCIRBE5w12rhZkgtsFiRn5A3OhYzRXg5CDNx79ffE=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796067135; v=1; x=1796671935;
 b=sWOuDMXlzimzGB/nQbdEDViLdqOa+X5z8eo3K1cOJo+oAmhtqqUngMvmpz0rL4LnxGSFZRrI
 b0ORkpmiRcb7krdUnHkvHOMGHCNOaPssKLb+Fw9ZhnHZmMWSeXqiXA2zoBzYqG9xZN92Xf6CqLN
 +uXdpToayze9Ou9ocXIMAfi8=
X-Envelope-To: u-boot@lists.u-boot-project.org
Received: by mta10.migadu.com with ESMTPS id f2095da9ca873a21;
 Mon, 30 Nov 2026 19:32:15 +0000
X-Mizu-Trace-ID: f2095da9ca873a21
X-Migadu-Flow: FLOW_OUT
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Christophe Leroy <chleroy@kernel.org>,
	Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Bradley Morgan <bradley.morgan@linux.dev>, u-boot@lists.u-boot-project.org,
 Heiko Schocher <hs@nabladev.com>, Tom Rini <trini@konsulko.com>
Subject: Re: [PATCH v2] serial: mpc8xx: cap SMC receive buffer length
Date: Mon, 30 Nov 2026 19:32:06 +0000
Message-ID: <179606711381.265470.18151644817073506575.b4-ty@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179582176494.3807001.3645437772294577275.u-boot-v2@jaeyeong.cc>
References: <179024275173.70674.16356876476594066413@proton.me>
 <179579209485.3201180.9953622119991566579.u-boot@jaeyeong.cc>
 <f917b336-db53-4bfa-9caf-11827755ff03@kernel.org>
 <179582176494.3807001.3645437772294577275.u-boot-v2@jaeyeong.cc>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Applied to next at u-boot-ppc, Thanks!

[1/1] serial: mpc8xx: cap SMC receive buffer length
      https://git.u-boot-project.org/u-boot/custodians/u-boot-ppc/-/commit/a670a4962ff49f1ad5678cc2f3c44f9ea7dd3628

---
Thanks!

