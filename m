Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45E96606A336
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 15:45:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=trjma5aq;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=gJRaAkQ7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 10AE080EC6;
	Mon, 14 Dec 2026 15:45:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 80e5S-df9kMr; Mon, 14 Dec 2026 15:45:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 27F3280E96
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797263121;
	b=X5IXjfnmslqw1dYboT3TdUxuau6Vy/B/mPxpCcAXKtujcewpdTrIWRA8iwZ90YkmQLhn
	 8xczQydwDZGp7ARbqbFM8R4vj+fKaIzen7LSZPd07jTi4aukRSG2mDbIcF/B+m47tr+Y4
	 VuYbZ7Umvc2WFztrm3d4APJhZS5JXcunne7/gDZhtTUyhTTADufMs7HoB6Lq7A2SMkH2W
	 SusHuNSO5dK62tzTaiCJuUAJinrLvDEHoEfgfb+sKCV3ZPC5MhGRHsBFEBu73KyGANqom
	 lOMH0bMW1VXWQQdU2u5ilzujHnkrByOfYPtmULtF0xIjuuNk1dKecJLxau5xM+F0XAA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797263121;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Content-Language:To:Cc:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:UI-OutboundReport:
	 X-Virus-Scanned:X-Virus-Status:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=TBDGYxJgW9pUThuYJfB2VE/FIhyyILJyyWTWtsjyekc=;
	b=XesveZ8MqhuAoVC8EZU4rMCHK7bf3v+O5PB6NqDHPBqNwfALKWcUlOMMnNbttxUYT//4
	 mJSLi5it8RHQFiGGSc6XGDhUb/X3/gR6aQ6TbEnXvXAsBGKjBDWKYW6Y5BeWfGGUUxJzZ
	 nLtM6EfPAuYJKxTd1MR9OutXYXq8ec9kfA9Xv4KN++VywD8F3bGkgoiv4ricBRlVXv260
	 /gG8UMJvACR0MW3/hK5FdxDg6z/3TLZTMF3V1Xeg21bOuZynA9CbW6gZNO62hFipAqNU8
	 VzIwuFUrZvSX87hhQIHuPABCHqMHCQofKn2HMyUTpuTE8ygG1aDDT/JOEwMqx+Wv8Lw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797263121;
	bh=TBDGYxJgW9pUThuYJfB2VE/FIhyyILJyyWTWtsjyekc=;
	h=Date:To:Cc:From:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=trjma5aqf8g/iBkTbIom8rJlfVRrjanRSPiHmTymUvWyUOATjdToVRimgagJX3Dk0
	 VjxxYsfRQ1MwXxwTi6U7wY/S31WRzmgTDl9CBvJmNGpqYUxfG0mGqyKWx9X9sssxwV
	 hPpRF6n8ivgC/4ie+Auf5HNq9ZbYIShw7cNNZvkUAezvEprGgz7jjDoJbJRQ+raGZY
	 oEfQSbkK5r76iHtS0RM3Munmn46vZYIE6uRZINxvtJxGZoH25vYiImC0o2gsRpdeHN
	 BbT6LyUL1IIiVi+uu1IYevRp5k8QUamUU7rHG0wVGwtnJqogMiD3s88kPA8JLelx9w
	 E1aPb4gRyggAw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 27F3280E96;
	Mon, 14 Dec 2026 15:45:21 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7E6BED3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 15:45:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 702AF406DD
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 15:45:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J8h-H5jfFEo7 for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 15:45:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A8CCF40663
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=85.214.62.61
X-Comment: SPF check N/A for local connections - client-ip=85.214.62.61;
 helo=phobos.denx.de; envelope-from=xypron.glpk@gmx.de; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp4.osuosl.org; spf=fail smtp.mailfrom=gmx.de
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256
 header.s=s31663417 header.b=gJRaAkQ7
Received: from phobos.denx.de (phobos.denx.de [85.214.62.61])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A8CCF40663
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 15:45:17 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 70C01840D8; Mon, 14 Dec 2026 16:45:15 +0100 (CET)
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 277818056B
 for <u-boot@lists.denx.de>; Mon, 14 Dec 2026 16:45:08 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=xypron.glpk@gmx.de
DKIM2-Signature: i=1; m=1; t=1797263107; mf=PHh5cHJvbi5nbHBrQGdteC5kZT4=;
 rt=PHUtYm9vdEBsaXN0cy5kZW54LmRlPg==; d=gmx.de;
 s=s31663417:rsa-sha256:e88Oxnbb+Qp2a5Eq+SWarIs+PeWg
 nFdNr7LbsgLLzobVy0pnlQDRxCMaBxTk+oXbEapFoHDZ1Le9pHWRY+6SKU5FwA/xujsQIrtDGgi
 jSDCc5Umks7V3tH2Lak+n+fTrPItLJFMCG9CzY6UpRzTsJ8TU0ZGs61V13vPIv/ARClwf94sl/k
 fitgnwUfNGW12FCOm1Hsi6GX99tVzGeKgDbocbjUlSUqDg9T4boorP/XfyTHMHOwcPokmzJel9X
 utWLdA0pIsQKb0mGWlCxApLOY5Oo+zsojeq1Az5WmkjGlvzKTfekkqTsGfbje31MtrdgyS5BmSX
 R0nkjIvIdPi/Sg==;
Message-Instance: m=1; h=sha256: YWxj+460UDiNxAQCIYHBmzIz2bs4g8HsiwOCyrRvetc=:
 Jj1BMzDw+Y4YBPy+Fgqp4fJDqYPuraZeDH78UNxLfao=, sha512:
 N4IaC4XgCadXNZ/CPRBx4ljQq8RuluVQlJq5hoZZanJ7/G+s4K8s6QO9sBlNXeiBeJFJ4eMXO4CKrpyK6S4rVw==:
 q3JXMg4Kg7SkPDiI4/tRwF43Rl1kyhsDCLPo8A18LWA7WG55FGSVfuHO6o3ROyqEBjSVb5xGyeYTUwrsU7ZHnQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797263107; x=1797867907; i=xypron.glpk@gmx.de;
 bh=TBDGYxJgW9pUThuYJfB2VE/FIhyyILJyyWTWtsjyekc=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:From:
 Subject:Content-Type:Content-Transfer-Encoding:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=gJRaAkQ74qsBk1s12JrX66acWoYcyusIPXYzB6ZOKszk+ySPDKd9J7pUrZ2vTILG
 CsUS1L++RFXwPwg41gz16CxZlqQCpKmxb1SoG6ilPmU5TTysTuUivzE9v2vJqiKUh
 TEAWA7vP/qjabB0sPiWuHHVrYglRHRt00BSTP94Uph1tS4Kio4eeHoufhI9jDHdOA
 tKKY7CWdl+Igv+gXNqs3/8VPI+6ntPBwIekNaelLsd8RO79iP74DibBsQlVO6+JCg
 KoQ+s6d6/QLfAL7wwSQpQ99tfW0m0AWV2JUdfNLQMjB+l+31jKxwS0OCRdPd8H+6T
 qkucqmIOlHGHSvhXCA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MWigq-1xsdvm0YSe-00X15N; Mon, 14
 Dec 2026 16:45:06 +0100
Message-ID: <64a755bf-46a1-47ee-84e9-76934e8608ff@gmx.de>
Date: Mon, 14 Dec 2026 16:45:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: Tom Rini <trini@konsulko.com>
Cc: U-Boot Mailing List <u-boot@lists.denx.de>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Andrew Goodbody <andrew.goodbody@linaro.org>,
 Peter Robinson <pbrobinson@gmail.com>, Yuho Choi <oss.patchbox@gmail.com>,
 Vencislav Atanasov <user890104@freemyipod.org>
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
Subject: Pull request efi-2027-01-rc5
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:6a7Cr229ax9ORYEv92b/uyJFSTkBfQIccUlkL5lvEuAU3gIejuP
 L2SWwTXkYgnpKaTiVqbKIFKMtUWCoWwvo6bE8lyQHRZzjDoYBkFzwrQaANKY7hRAVV48pkz
 rjT/SsUY2cAIVMQGnatziL9IZK/jLPuq3zoyw2KddSlhYEQQqo64NvIttqTxo+AH+C6g1Mb
 p1D7uGw0WWsXC5D3Y68iw==
UI-OutboundReport: notjunk:1;M01:P0:WLhgdgzfAa8=;XRELUeDv6mta7zDDDgsSK6XMSVv
 xMbG5xIWjHsGNOHC0+sFjZfXNQC9db36+iTVxEdIJi0GafThcSZvH+x8jij9mZOfGZU97x4av
 Kjb+XwZU394BKEJ/u36pc1v+Dr+Fbkva/DtQPOGt17qcnJD09InL1F99EDCKkDRWFUZhnq4PA
 p1hoxGg5P1+M1ZVNjonbGmDNyzCklIjYMu6RhN7RvyZKyIhVB7PcAgfmVFSJ2WI8pTil+J845
 EP2njd8npqKWPcAi/O1ixv0vqgvtvnbUfcDke+3OIRM/He9hW0vmB9w9cn1WTkv7gjHZOMlkW
 0ivZqYhjudmrADgZ/5pRRuFS8BT+PbaItJf7XHKB5e3cqu+dPHpD4ToLG3iPW7YUs+5MuUah9
 ZyVHFS8qF+TPTpoObz3OnPHmWHCG2Y0+3+FhS1GtHs/30ILXbyzVsi0lIT6J9PV5foH2+1QJg
 Hfx4fHMKNYh/N1uJsZuEAgm3/+3Jqb3zrEMcUD0ZyFaoSladEQs0khzreTU2iLwGuupGvYwEv
 IdEWSaMrppaWxn9rkjLNJcftm0jr8wZvWwggUWnKj03BK75+90Sefja0UFlddgeMxYpwte+BP
 kFoLRkoo84NfAx8577e75Eof3VJ//jAjbzmLxgfVNJO5punm1w9NAjxa7R2c8e0KUcZJSk6Ks
 paNYA5qGPzU+k/728QGFuT54Pb5i5lkDCiN1xx+6ZJAgUlOvNxv888k0dAHJP+8HF5n/eqbMa
 X5S26Ouex31tcR/bKVjsQdFoYK3GAd/XMfuN1k0cPfh4AIcis5LWYba30kwpdOvcGHAdNQu5L
 Dyk3/Q+DW+gxj85NnlzRH4WAItdwOZVhcncPoNSPmzIQJelfakKpfnJH9Mfpd2b1gCfu4KTtz
 ehvsI7TSAghLqYdFcusOnB5tyDICzviIXVHzYCgjY8wqRdz+/N5Y9MqFiqOGloSW7N4eRrGT1
 3WHDpG+OXIlXnOAt59E0Lbt7gVl9+oZRATII9i9WXDLHobHTsgaDkjkIpjToPatBrw6Rxn3wC
 eupOeADqPeadOZlwB2y0glcWyQafhtB5gtFweWRS+R3OmlO1xI+zKg1LCxkQwAX3KhXkui027
 8NTYUcmnRMMIK2+/ShZD/N+ynEIKI9B/R8S96vtOmu1vh2MyoqeUbylptDLqAG1KGt4+qSWmn
 NsTjit1cjKD3wAsr+6oNj3H2VxqGnfJ+utIFa+p/QC2eJpGBFUhoBok7kLdtn5r+FA6yH3Tfk
 mhP1mcwado8aFG/TuJumNCauH49Gs3PlQ07vNUPm3HDIb8PVSL5Ydtcq5JxDBxTf+7gfnzyx+
 +vo420+Tdnza0MOmKhHeEeqxnH9kfX4UPNFnEDDMAiz0yA+busObgkpV8/QhHfAfqizq5/t6q
 5hr+0AzkGUoN8PQXlfWp6+FckMgh0RnmdZW2EnM6SlLjq9Bxk2wpHxkgt2TOq/IVZhwHqfvQU
 LNthmG4ej9jmA914gZlTa6Ex8548AopPEueTg4JE2DNbzwCozqCDMG1FMRV9Bw3+QxiI3uw8e
 tFtdp0cMgVyh94k1WMMUItX7Eek4J9VQy4wUfIGIVY0uAo3rf5859FRzP1Kt9zT32sJsSB92A
 WbQfDlhjcXzY9Mm3X+Am17neHTsNBmhehLVWUWFHk4oMlkvGax9PMv1GdvDKf/AVjCkR1jfmm
 ruSWVI/CelxYpuVYioYSspgUijnR3sCXa3nTaSx7R1D7dicFoD8MtcdzfWdNfWtnLYC1LxWsF
 +3fwqrAjlSJ1u5v7/BXcpD99VCDjLvK0Zltbo2xZS2HINEbUFh5PZyCRFwLGOuqzSVL8gq0Mr
 C/I/mJd13Eb/UEP1QsAY1btnOXt7SbAdFZXnbb43KBACYVTbZR+z8HSQSyWrj45W5k1gobzby
 Jk2TpYOsyM4YeK6CE3scsNR/P0SgU+MM6nySdrLaHx6cz88Pft1+vEPiM8lrXWupu50Hb1q/R
 stfd6Q2iZTSa2lkhtoOh4gBNFXtp2hig+Au/gGhBhAtD7t+zmQsbtnRcFoP1I2yWt+RKmvPNL
 i6xJGdD1q/r9+sZi7ts/+ZF3cAkkkdq4j0Jy3sFZfS2nNMcLLBfts6zLGzn2lPnuCX1keA8ao
 ijcaT9VuUWfuGNPrujGZ9//GV3WpDyKs8djvqQs41rse1cptAWhDM9HHxMcOAdr2sLEiHCRKJ
 RcCJTBkzVC+q/jfscxEJ0HSTcv5khP6nSrSbFGt6kCsereaUzA5v1zZfw9nrYvUvkSz55b1kt
 YDAQfA55XQNX3KKoM05i47i8yEWHRzlopp0M22yMXGa81Xe9YuAgXe0CLN7AbQyhEJYQ8zyj+
 qJL8dwZmvJNBLJNwLXySUvZWc7zxFN5YWgIr9XRakTVVeaVZutMfCFUgRiZ3iYipWTfrvI1Fh
 ji6hFosr47iI+4R0mY1cesG0iRU4rx48H+EKSQI3PoWI1EugmA0kK66e6aMhRcfsaudmb/ytF
 iL1w82GD7A1OGmVGnnr84GbJbi8rF4dzDRJMdcrW1mfUGHXvjEc8H5/Kk/L/1ZpBfQ40TqwDZ
 JSAOdSPb4LKvnMQ2LpN5aAnVb0/gX3Jl09OJF7ZftF3P1D1gyNCVzoH9hJ/Zw2ci/u644ID+4
 hHvuA+Xv1riJdO6RgitoqZoSqTSHE/Tl6xJxurarGio9t3Pt77LFv3oLHw22AQjWHsOzJPkU2
 oWrFyrwYYxG/aphMN/f3FQsOWz/RQp6f8SY030L92e6+XiVJYdpSAkvxv4NTQJDb+16guuCkk
 Ms4okZ690vjgnvQklLcuIogQBHd0UPWap23TQzJZakFFfibUJnAhqbhAteffODSnfKRkabceo
 ujQaBaTCUuc7hASBUEqHT4y33Eir6iYEVA/uibvAmR7W5gSQEWjN+pfgEmYn3QtFcSmtvjoTL
 qlh3Hb1jEto+ej8JhPMZRfOwoJ+USMIk4p943z6A88AQP3szSL84jhPTevaOn3ZN1PT4yfA5K
 lIhfcOIcxtST/3VC8H24lBz9sTo00l1i1kDjOUrlkk5wYdOs7XiQH1sQ/wb2FQ3IjFC4OYHIR
 CIh8LQfjzIg30joyY09uEWy0vLNE1EPRTsSsob3/pqw31nnLd4l594DVwqAqeKu9gj9IpfPJJ
 oZiBhO3B3nBCdS7LR0ZgfzC9GezXIgKkOXzgHVTgdIi8XpCtXHvIX00LXH5DaOXUqcTC+94R9
 F/NyrSMGPLMpqtZ+9fBZtRML7itSyhMxhBXfQ7M5zQxYlW805KpO8vyyFBarwS4yvBVdOQ5D9
 rgbBNgvP/mLeIvwHSOKWYCqo03x9+Jb++sc0hzLegLMsWpo+FFwFMOvf8IZl5zHnG7g5EaDLZ
 FmSAEv+Q2KiFtEsn5le2qgebOZ57R8BbmewAYD3+lWv+GoEv0zjDdl83Aulj7iXjapHD5wD/W
 q77V2oV2h7ijP0DtVqDfRii9Lit7I9TcmTqVOr5mC9sbHK0DNaN5YB8ltHrNwjzfwrYkg5T6g
 uvHnh9N+8woh0KqErsYFcjkHn8/FJ2q7SJrCnGWdrdhBPBUHJ94bHOWuZKRHnravzyjmaoaas
 5QNsUvsW6uiaLyjHracfq/Y9qhOjdAU0AQlyUNICM3jFcNK5Ipb1zas+5pMurPhlGtHTbQ/Q4
 JlH5jQ5gBly9lP7vCmiVNKC/11K3sPIjaYsD0AygI/660ZoC4dqkphL+82vCd5A8TzYKhXsKK
 PVZeJZlHRe4fgzZJKEXVH+MDcvc2s7BeXSztc0XgDdfiNtpRyE+mqWkWmSEYQ+KnKqBAqq2OQ
 EabnJzVQ3zBgaG2Zo+xLKTUlrrSFxNweK1i62aZX7WAPSRdHv2bNOWmRrn+v/AL4Mw2aUEgKh
 KGdcsrwlImKSbLEKwVHc2TjMeV1RpewrsClXKL2R+Uu7VCeFeZztU3qxkrOOdRm4orEZCtLjk
 ERN0vVv/UVCh/UM59iE5idfZSk6J3ZFIuaObHUkk2ii5mSpCoFEzwHGdO2tVc8rjxqCvQ7j0L
 ktN54OLQfN0wbCrajlPsMT44/FU0NQ9olPocGRcGKOn1PseMmNwqgjL3tCfAR5xXXCJ8UwAxD
 d86sqxWz7CT9adNtxXSfifZKymO2tIs9i/fgsow6fyZT0J9/4Jqqt6g7L9FM9J93D1HP+pboA
 DKpcfKj3PzjU8bU2pXcyE+tR0mAJeQp8UdzGFFcrBySvw45kHMyl1IaCVfOGbIwA2BSL8ybq7
 BIDBgVTeG+OW8L+M4yc59PU6L8icwWD6834lsawAFZtJhIn6+4hJ0ukYVfrHmxvTPlrSuCoTw
 qG6bqtrB9uKyodobkd8XEEHy8brfrwygq+22VUbpZQL/aRUNIswxkxQ4EILv3hecb2RBWx6gk
 Ffho946Qk/p/DYOaD81UhkKfQMGXF99629UpABt/gbb+638PtyvsOI6wTDAccCrOq3JQlRxGX
 +LzGN2hUMwRYhbvmdaVWk9164mbsrxhN77/94QE+MgRbGafu3+nL8uOOz7ZtB7bAIKaVNHi74
 OM2CpFvDPl/CVFA5gQ/70wS9YnK8gY1XB5I91YZnNwszc61PZclYlxcYNG33kDeA1GW1j0tU9
 aek+f9wXFp9QCz0RA623smQsVEycb/hr7FeY22vDQp4r7rPDeE2af/VJ0XgJJG8EYpKVR4z11
 l3tCct8Uw5ZJGF8EOtXpS3CRE0bKRDWrdmMy0RbWoAbNeBA9b3dNiYwz6+4HFRr87qYlIk2y2
 qzdIaZruoGihbT1qM1ykOiYdWMwRGYZWM6mKW3b08Dd85mJIFvPK9rQkIGm8If7JKiEQzZ+58
 5+Ak3wzW7Jy2PHUtPevXxJcoaiU3uRQsVMbOfC0Ij+mTEBnJF4u4IsNPXEc1LS5haqjnqPmjt
 sWZxKRbsbHJIsVmY+Oyhwj4IT2PMlRHotwFUUHA84PAhS5isOJcYlIMGfiH/e8Z3KOd3B021q
 /lfic0p6C7K7uOZ9zal0N7Xw3t2Sjc/P3Gt49rwTWuA/eoJBgtC+sefNfDBZEDArrLM8tyKHA
 E/C1xmkhZq7uACGUVlOG2og5ydL8Nsi2pGcJNE1/YjZJWT8BrW+/B9S0yIIJBUz64sFOQOhTx
 q8sIwEXsc5RLyGI8KkakBFsIx7SjjLnkwBc7SjN19HDj79A2IoPHTfLUMHTCiD7rqpKJqFybi
 7yigdW2C8lFMCO2puLKWTD5PgkEMOU50nJ6eqieLVdaHiKqkj0/O84HYWjuW73tLHftEM7xaw
 /KHlrA+YpzlJk1dL1jggHAxs3yxVOH+mrn4sGOxsCAtEmfWRBzf6rmyuBKg1BvyDUQz2pSYNH
 wksksPbFcqrQ2zw7EKuuS7vYW4j/n8lICYpo5WlJM4FO9UV8V9vVbZMo8N+0prXl5BWpqj3Ii
 Ynh7YZZtOpHPVdyjxNgjCGSSHNZ884R9BFEk7aMCzfmBTtTs8KF0y1a+fflHETSIgs3LDzjB2
 S1O35pLkGVXAw32/12h9r21eT9b+gfxXLWSusjbU8yQp9YnRnFBhjL8wVQBLrYBlkBKjr+wP4
 kFIO9tOo88FdK5XMjxVMIfw2G3dfmNTtGzLTvqQ2JxoOSY/o5m5O3ZRNtHeC4FuixDAWfCtt9
 RztqV6hH/Y+PaZVqpN8/phaiyigfMgbNI1+hCQhXfQ0+Id+jWse+4mmcpoXC2+XPjzP/KhtVm
 PRrICxfm59jZphrgv8i9iiQe3aDArY1yaUVlgSs80vn6HmAWsR+RRiJ10LvFBMW3XIR6Zvs8O
 aJgYVePm9du30b8+mUwxixBtZEovbFkCDnF/kpokVr0xmS8ja4Fqk9D7ljmXymhrFWkBvc1lO
 Uz909JC9oVNYifqB/EQVCxvlzjZbfWfK24jsC+Lb/OTXW6EinQ3def+gx9Z+owCT+yytQFcZc
 WZ0CdBbAiwSpmMJesJYwfy8zh4FmeIP2c+mCRrJPRE3jneMp6WEUpOdt0rIWN2AhO6/CkdnFC
 ajybc1Fi1WfPB81Qn3xMCh4/hnB3B7CTaP7HjYlFK8wMmllsK2SyB/H5LhbgzGinbgDtuAcZG
 OLHA5DysBcAhkao1+6znVzILCKIbJqHiq7IGbKoHeua0MlYpQugjEy/FvSsc42EAsHcwtY6hX
 vQK74P4LcxpGatzOCxLFcntw1WDK6z3NLJCoAhRPS901DDcvd9e4UPMHRfJLvF6fmdTFHHIeG
 4g6zJwlggqK5l+UfUcJX4pFBV/lMyWhgGTFpZemofhzF9t8XQHwmvu8ZWHlnNBSig+ecgmrLF
 0EoTAnXao1zBYkR8Q6QPJeFuzBU9HFOBR/8BYVtGmYUdYzoJ2y6byZwLVGN6zFY1eszYzFhWy
 wVOpkgxFiTIW14/6gGubmU89affCBUu9xcB/6jA6wTn69C167H+kk9vng43TVxTRa7hPhFbZN
 2IDpj3XvLaysW9oWCd0Gy4QKACKRrhThPuZe5bhCmdhO/10SoTDusb6KdfVDivWqGdI9e38kY
 aJEJR8iq8u0CDbp3co+tXJvUAS8dB/ZV0j+ZkG+oCeYHbg1UyU39O9Dk6xlbY++QBGPfdi2a4
 11UX7mO0yJU3/BUx8ZwD3a/yhHSLIBpJ1V1bKI6/LsGoGet8G18zPg+rDtnuEAPlgfbacDOTm
 3It8C6NZ227FBONB8VPr1ue8Nqaguoy7za99JhVyyFXWrl3vT2azS5hEURoR7CKeuNS0PKxU0
 BCrWH6jqAojMixfjSf1GiGCRCnQdsu8eKndH2vt4Yz7AgqLw82EKJeMWRuxLmgFPsECMjgBAy
 F5o6kHhyMOWGxESrEZ7k8GFZzrHGhtsC0AEOOkat5nY9dHSNOIN4vMUm2VO/nyhhGUx9XHFDv
 BbCcMutI91xOt1GimM3cvd3S2/A7P9f1UPgd4w2DzoZo0ljcvrI/z64dWhOve3O26jRifSA9J
 O+Ku7AeHLcmmQt94W4zF8C2Htjm8x/l59f3WIQtP0Tt0P/C1Gh1Y+8PrvaZhedhaX0sEBFPpq
 AL0oo+D975CIJJ5wiGCrG+fsjvsv2GYgAOAqs1yL1iOVOpAkP5rYs1blg4/s+Zga4oY5ATO1M
 Co/JcDmM3u/yIb3pc82Of9w4QkQjZSMCKSh6Zl/Nne1y7Moo0c2XIAm1kfU4FifgEOZy0TM9u
 7fm7oJcsQxAA8lvTPZSsV3LV+hZokz9nJjEvPyy7nKoWcgsg43CCCUczYkXTfsTs9XZc6vSGo
 DHQYjYZ4y/4aa4sH/Lps5nwaT2NDbL+I5bF0rpIzGmA37BHHQAQ3UnXNREhmLdrA==
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dear Tom,

The following changes since commit 496cb67596cf83a0c75a9ccf138c6fb4069c730=
f:

   Merge tag 'mmc-for-2027-01-rc4' of=20
https://git.u-boot-project.org/u-boot/custodians/u-boot-mmc (2026-12-08=20
11:55:32 -0600)

are available in the Git repository at:

   https://git.u-boot-project.org/u-boot/custodians/u-boot-efi.git=20
tags/efi-2027-01-rc5

for you to fetch changes up to 15db4d0959691413aa6f5972883a2637cd7e5f9b:

   doc: Add section about mail providers which modify Message-ID=20
(2026-12-13 16:52:47 +0100)

Gitlab CI showed no issues:
https://git.u-boot-project.org/u-boot/custodians/u-boot-efi/-/pipelines/24=
24

=2D---------------------------------------------------------------
Pull request efi-2027-01-rc5

Documentation:

* Update docs on testing
* Add section about mail providers which modify Message-ID

UEFI:

* Uorrect EFI_SYSTEM_TABLE_POINTER crc32
* Use EFI_PRINT() in efi_image_loader.c
* Fix use-after-free in efi_load_distro_fdt()
* Unload image if efi_run_image() fails before starting it

=2D---------------------------------------------------------------
Andrew Goodbody (1):
       doc: develop: Update docs on testing

Heinrich Schuchardt (2):
       efi_loader: correct EFI_SYSTEM_TABLE_POINTER crc32
       efi_loader: use EFI_PRINT() in efi_image_loader.c

Peter Robinson (1):
       efi_loader: efi_fdt: fix use-after-free in efi_load_distro_fdt()

Vencislav Atanasov (1):
       doc: Add section about mail providers which modify Message-ID

Yuho Choi (1):
       efi_loader: unload image if efi_run_image() fails before starting i=
t

  doc/develop/codingstyle.rst        |  7 ++---
  doc/develop/sending_patches.rst    | 14 ++++++++++
  doc/develop/testing.rst            | 55=20
+++++++++++++++++++++++++++++++-------
  lib/efi_loader/efi_bootbin.c       | 10 +++++--
  lib/efi_loader/efi_debug_support.c |  5 +++-
  lib/efi_loader/efi_fdt.c           |  6 ++---
  lib/efi_loader/efi_image_loader.c  | 54=20
++++++++++++++++++-------------------
  7 files changed, 106 insertions(+), 45 deletions(-)
