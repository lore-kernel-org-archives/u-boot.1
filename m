Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3DAF606A31F
	for <u-boot@archiver.kernel.org>; Fri,  1 Jan 2027 05:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=l8etF/Ys;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256 header.s=s1447476 header.b=kCzPHWt9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 869FE406C6;
	Fri,  1 Jan 2027 05:48:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VAlJ2V-dg8VT; Fri,  1 Jan 2027 05:48:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C60C840626
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798782497;
	b=AC2e6L7h/aXd21QCLZS3z10TTL3XNp1QSoZwWaCgbgPY2Bh7xuUVMjwCJ9mMJZIDhhjt
	 bCuAdzEtDOhH9a3aCGGiZ4AcKoptue/9QdRNpk7uqVccNNiSFoYN1q/625znS+YHidqzj
	 9A5cv5Ub/WVwkED1bGp0O1yq5sBSVv4X/I2uqijSLe2AMTLa8fACBky6UsccAACrnXqZ4
	 2kbZA8PAO0xUh7XPlne6tpbWA+yFctkFnke3FO9Ot2lkUDVOGE9Uwv4yoldMXStiGvP26
	 jDHFBJ97o6oPyxDnT9kXJxKsDnzuMw9YoACAOPHUKqT1sh0GHaPNeiTGNfiKJaN4kSg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798782497;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To:X-Report-Abuse:Feedback-ID:X-smtpcorp-track:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=jbNy4M+/g8OZ97YyRU1o3muVETfoA5sjxruBxz66oyo=;
	b=o11GGn7B7aK8Am3i+lNmq5z7RLyA1qFieNHbMsjVHvLWaL1D75haEsRzVgEUiMyf3u8U
	 ss7kXvrvocqhuykW3CO0tbE1+Cxz7qSe3ZS0s7mb2IkA16bw/4n/O8BKY3SFkO4IVvboP
	 frQcqDG8zlDl/y4h7nSd13SBrjpBRbRzQujfU5BaWPKawomYxMJJCF/9f+CDYo0B1YGjG
	 TT5PD5XONavPyXf+Th0GpgdfduVqCPQfMgkb/QY9Vsb2Aa0sCBq288PibutAvMtAavxuY
	 TzTrn1YOFJi7TgdQ8TUkCg2s7J51xT6BsBHhExz3GyQwa6kH5sGhbOxAsIEYM0pB0JA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798782497;
	bh=jbNy4M+/g8OZ97YyRU1o3muVETfoA5sjxruBxz66oyo=;
	h=Date:Cc:Subject:From:To:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=l8etF/Ys7FoM733YqehC09VUT7w4JMK4V/WQwl/p6RTiS0lVqGKJsJ0GXHnb3DsCU
	 Jifcgg7Xu6uOqslmBwuiTRbFzqTSKurrF7FyC+3M1IyJQXLQzo6FuBx9Q8NkMfg00q
	 g3bSnqwGhfJh10QXVkvk1Kid23KHb/wChTCnt+OjUZeLv4agIp87rSrBTSvDEaP7zz
	 ikkNayVxqfjYqRn1bugm2iihMofg32mVkpQPs6w/GrjvjJLLNjcCHjeUeyNHO1e76s
	 n6+0T+mKzGkTC1S7sO9GxTJgfPx8i/iYSXx+wqc5uuJ0sUkIzf58yriAhG19bvF1Q/
	 UYpwSt501YE4Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C60C840626;
	Fri,  1 Jan 2027 05:48:17 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D409776B
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 05:25:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BAA6B60822
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 05:25:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fkVWqTUcVPWI for <u-boot@lists.u-boot-project.org>;
 Fri,  1 Jan 2027 05:25:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org EA28F605CE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=170.10.71.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.71.151;
 helo=a5i151.smtp2go.com;
 envelope-from=bounce.vw3o315y9ns9921=e9beenfw3ecu=c08o19nwyw1iea@em1447476.vominov.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=vominov.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256
 header.s=s1447476 header.b=kCzPHWt9
Received: from a5i151.smtp2go.com (a5i151.smtp2go.com [170.10.71.151])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EA28F605CE
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 05:25:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vominov.com;
 i=@vominov.com; q=dns/txt; s=s1447476; t=1798781121; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=jbNy4M+/g8OZ97YyRU1o3muVETfoA5sjxruBxz66oyo=;
 b=kCzPHWt9tOj7ZCWseoyNHzMPE2/ckWQubk1R1X2BfHIi/SEl4LH+mtBqNU3rcPxwMfFbW
 7hbteyU0TGrcaaQ0slJ37iT26grOxjx6scMpqMoryjexRD7/67ZkOVc5GLFQ00zsTw4HnZx
 pMVFkyI5ImbUoNx6CqaAT6lbO3P0CJS559lgSsmvjZN6i46elQDfGFoPLlUo4YCTmnIQ0xl
 paDVZgcDgBYlRzBMD1gIvlM8hyc+IQtO9rxJrx5fOiBF7bVWawHUpLVzjnc8D8RFkYI0Q+z
 L5eP1ogebAe34fPSL7sF1OR567Vr0FhpFb4+DD3maM2GaKonaHUXdS9C9tWg==
Received: from [10.145.253.50] (helo=localhost) by smtpcorp.com with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128:X25519)
 (Exim 4.100.3) (envelope-from <anshul@vominov.com>)
 id 1xjV8d-FnQW0hPoa6H-Ufv7; Fri, 01 Jan 2027 05:25:15 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 01 Jan 2027 10:55:05 +0530
Message-Id: <DNZIONTB3FHZ.Z3XWWRZIRO11@vominov.com>
Cc: <u-boot@lists.u-boot-project.org>, "James Hilliard"
 <james.hilliard1@gmail.com>, "Greg Malysa" <malysagreg@gmail.com>, "Massimo
 Pegorer" <massimo.pegorer+oss@gmail.com>, "Josef Schlehofer"
 <pepe.schlehofer@gmail.com>, "Ilias Apalodimas"
 <ilias.apalodimas@linaro.org>, "Marek Vasut"
 <marek.vasut+renesas@mailbox.org>, "Suraj Kakade"
 <suraj.hanumantkakade@amd.com>
Subject: Re: [PATCH] Makefile: make maybe-uninitialized exclusive to GCC
From: "Anshul Dalal" <anshul@vominov.com>
To: "Tom Rini" <trini@konsulko.com>, "Anshul Dalal" <anshul@vominov.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261231-compiler_fixes-v1-1-1d05064136d9@vominov.com>
 <20261231152720.GU7757@bill-the-cat>
In-Reply-To: <20261231152720.GU7757@bill-the-cat>
X-Report-Abuse: Please forward a copy of this message, including all headers,
 to <abuse-report@smtp2go.com>
Feedback-ID: 1447476m:1447476aU70_kv:1447476skddCFnQqv
X-smtpcorp-track: 7Oi6n-oml8Oe.yHpC6OvIcp0d.Ia6rNgkJWFK
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FROM_FMBLA_NEWDOM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 31, 2026 at 8:57 PM IST, Tom Rini wrote:
> On Thu, Dec 31, 2026 at 02:31:43PM +0530, Anshul Dalal wrote:
>
>> When building with CONFIG_CC_OPTIMIZE_FOR_DEBUG, the Makefile appends
>> '-Wno-maybe-uninitialized' to the cflags for HOSTCC and target's CC.
>>=20
>> However, this check is only supported on GCC and leads to build time
>> warning for an unknown option when using clang.
>>=20
>> Signed-off-by: Anshul Dalal <anshul@vominov.com>
>> ---
>> Encountered this error while doing a debug build for sandbox on clang, I
>> see that this was already addressed in the kernel commit 78a5255ffb6a
>> ("Stop the ad-hoc games with -Wno-maybe-initialized").
>>=20
>> Are there plans to sync with kernel's build system?
>
> Right, so this needs to more closely follow the kernel and then yes, it
> would be good if someone picked up where Ilias left off and kept pushing
> a kbuild sync further.

I can take a jab at it, likely from next week. Been meaning to better under=
stand
the build system for a long time anyways.

--
Regards,

Anshul Dalal
Vominov Systems

