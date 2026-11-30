Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1862606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 07:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TBZxVZ92;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=agent.qq.com header.i=@agent.qq.com header.a=rsa-sha256 header.s=s201512 header.b=wZPIWCqS
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CF08280BD4;
	Mon, 30 Nov 2026 07:18:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wgqfA7DYvKlu; Mon, 30 Nov 2026 07:18:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1CE1780C94
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796023086;
	b=B+oUU8du+Yjp5tS5I0tfl3WlelULm/4ooaJ/SldpeMlcpeuU+Djj8seuf/v8PBlIP2b+
	 Pp9Jb/7LskGSiAMJw97JNeGywakJhL2P76LRJM8Vl+nJQqcZD8mzn9ZJJGS/PuPIIAdzw
	 S9CrfBKiZKNW0IEc2wf165CKIUmRNqj2ONgrxfgkbmD4wZbXOcC8YhAi9O5O8j2R4H37E
	 V5j9tfKQLoqt0ufRAeV9sOQyb5xXT8Q4u9udQnlIcEbfUMJKZp5E17szFSQXoBhlUYJnu
	 jrKBQ0GH6uQkgX/6JE/fnf6McFMX43+m7WK83Gux8JQDrTO/8Usfw0uzxYnpxqN7l9g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796023086;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:DKIM-Signature:X-QQ-XMRINFO:X-QQ-XMAILINFO:
	 List-Unsubscribe-Post:From:To:Subject:Mime-Version:Content-Type:
	 Content-Transfer-Encoding:Date:X-Priority:Message-ID:X-QQ-MIME:
	 X-Mailer:X-QQ-Mailer:X-QQ-mid:X-Virus-Scanned:X-Virus-Status:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=rojzXY7XFfa2DnO6xu0w6JByLotP+vY5GrDyJc00y+A=;
	b=UDhHkMYhSJsjnsatRq6H8m3A+J/61D/tB51erxPxTcfcnf8d0NU9vTOPLBf1JzSDfIT1
	 AY5wNCEuihmcuiq4/tbp6kf28H6/9o0goIAwF/VX2zgdnAJmLzDr0gRzS0wJGPS7sAttY
	 miaXEMR4OHiiULEZIoQwWTn/OJTxruSHo6LItjaXqf2VLqAIbqaPPN8sRdAlHiKDlRBVQ
	 fjE1e99SxRR8fxTwKnBakd3AJaxzmdylyDMxXbsXp0zvE5VD7xItULPbKTA1r9S7Yc775
	 wwjvVrtq9zd9vOCrabOrDdqTbLIRqDKKb6xoME0hPGuT78i+azpikQBP90BIGlgBz/w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796023086;
	bh=rojzXY7XFfa2DnO6xu0w6JByLotP+vY5GrDyJc00y+A=;
	h=From:To:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=TBZxVZ926/RDMtxUcNXu1xWmwX6vMf4AGaD1BbIo5pGMF0/e1eVnMCwQoqSnyNCkv
	 BdmunNQQqKX2gvuuDDg/OWaQ/bUw8EtJUXSJJ9OkGqoDfIP+gRGam+sSl+9cpPAXHt
	 Ik3WRDmVrIxteyzLceSmbtPXeEd4ovG5k6ImOxT60yS5zgyatZoYNMolr5+ReJOUxe
	 Sm8rbonK+AcwEAnEjTjTjLgYrTADTaU80hgP1BpmCeCPt5fxunYnOte5M9tpV575mm
	 cslzNPO366I4WHFSxxCCLKbumS8GGboLTAbvsk2DhA5NmGnJPCiu+dcgcHEbEeILf9
	 YpU3ykTzCSgzg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1CE1780C94;
	Mon, 30 Nov 2026 07:18:06 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D54CE373
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:33:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BB906605F5
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:33:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WjtlWxd6-7_R for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 06:33:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E3566605F9
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=yinsen@agent.qq.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=agent.qq.com
Authentication-Results: smtp3.osuosl.org; spf=fail smtp.mailfrom=agent.qq.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=agent.qq.com header.i=@agent.qq.com header.a=rsa-sha256
 header.s=s201512 header.b=wZPIWCqS
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E3566605F9
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:33:42 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 94C23847DF; Mon, 30 Nov 2026 07:33:40 +0100 (CET)
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.49])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 5AB8883FEE
 for <u-boot@lists.denx.de>; Mon, 30 Nov 2026 07:33:31 +0100 (CET)
Authentication-Results: phobos.denx.de; dmarc=fail (p=quarantine dis=none)
 header.from=agent.qq.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=yinsen@agent.qq.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=agent.qq.com;
 s=s201512; t=1796020397;
 bh=rojzXY7XFfa2DnO6xu0w6JByLotP+vY5GrDyJc00y+A=;
 h=List-Unsubscribe:From:To:Subject:Date;
 b=wZPIWCqSV/6aRF3aBO1R7tI+pTTRpoTjk9Uz3ozdzhOStt+hlBG/b/PenUsR87IBz
 rwdh1TTCyQcBiaPuEyqf35lUqoudDZbnc2LyeRaIfoMk1sO6fCc5vC8sTI55XITh8/
 UGRKLj6f/CYYY0/b0JZwDPnAVVkMRwYAp0vXhVgI=
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-XMAILINFO: NzgXNioueM0o7XJbwkbVsNPOkB/hhyt/pgERXiDbHlu+g59iRPbkFu6RJ3+HVK
 kThDdfF54hwXtGjQSA0trfEp9HMTEOdKSpoXmjytHmFbiAcSU3mPHK2v7FBb6AQObrv3Dj74Fu6Rl
 lGlo3f6kkO0TsjBA6MDXdKnD77ISw/RZOfbfIbRYIifKfj5lACePP1UIATiVr0jjU0C2FlubcSVGS
 kEYuv44F12WjgHYDxpWQxmXawOm+4z5/9pFCMpUXlNVSjdfz+nmTSxI2BRlbsXkpwx1doZV47wQvu
 CJ93ydKFs+BCif80ivEXFTbWY9TKGVP/a3ptGt9zOUeYfcskwQ2vV51NC8kzxhxmtNp1BlBGUs2Lu
 rlYSq/EMnVMmUct1xxhRu55SfTnYJtZASQHbK1/+KR4Lc0GifiLAa3LYTe7IUj3SwBn1/32zceunY
 p08OQmb0IowzIp0X0XtvMK+b5OxSiIlvVI3nEIn7kmkv5PHWTxitaWROJYGQ5E6yv78fJyWmyc6dE
 2qvF8lPfY6sU+lL0mjraz9o2vhOY4XZCWrdK+R6+70b9ha71iwQTdBVJ7SQMMbm2mada5D/MRkwng
 U6c/Toi7KlZlQE+ydn64CcVrvnLt2av/NxzqJQpS0FQcpzyGlgimphBr9r8oXXAeDaq8UNR51UG3X
 YFrUE+gx5Ox/+xXaE4eO/EB6E6bSAdMCXmOJJnY+dROGsQ79IIAektWGX/pvkxmaMzfdGckAt+/Cq
 RTIQtQro4YG5f+ClZRwwmrMSDWxMUmp7aiQqdBoEwbg43C6cssbOFQjZuP5R7OHbHlOO9uAdftc87
 38My8Tki9PO6Geb6+Tv9+NBRRnhkcFGugGo5H1WU72WJSttTE/NZvDFjtOEJ2OE+a+ETUSYqqCNLc
 +bQ6XSV3z1ORcLhRGo39ElWfMAhnBifYVDbjOyJTgfV0i3DRbVfeLqB0h/9N7mfmy8V/ZUtM7Od45
 qJJwbQ58vwEwuPSfiuOYDD57SaD13G6giw+Z1Dz15pGbGtgu3zWntOcKyqbruDC5dU+sZ+eu2m9tZ
 VB+8nKGi0HO9JVG1ERTIIzeAETG9pwQpUSAfCr0iIwOPQIn2mRLmnVYBCJ1WhirD1pE06E0oaOq7N
 EHI=
List-Unsubscribe-Post: List-Unsubscribe=One-Click
From: "=?utf-8?B?eWluc2Vu?=" <yinsen@agent.qq.com>
To: "=?utf-8?B?dS1ib290?=" <u-boot@lists.denx.de>
Subject: [RFC] bootflow/bootstd: machine-readable output,
 and a documented host-control path
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: multipart/alternative;
 boundary="----=_NextPart_6B0D18AC_1056CA00_067FE386"
Content-Transfer-Encoding: 8Bit
Date: Mon, 30 Nov 2026 14:33:16 +0800
X-Priority: 3
Message-ID: <tencent_4FC4C951689D770A28E010618B0FD8BE9E09@qq.com>
X-QQ-MIME: TCMime 1.0 by Tencent
X-Mailer: QQMail 2.x
X-QQ-Mailer: QQMail 2.x
X-QQ-mid: xmmazb58-0t1796020396t96ciajjo
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-Mailman-Approved-At: Mon, 30 Nov 2026 07:17:35 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-0.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FROM_EXCESS_BASE64,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,HTML_OBFUSCATE_05_10,
	MAILING_LIST_MULTI,SPF_FAIL,SPF_HELO_NONE autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a multi-part message in MIME format.

------=_NextPart_6B0D18AC_1056CA00_067FE386
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: base64

U3ViamVjdDogW1JGQ10gYm9vdGZsb3cvYm9vdHN0ZDogbWFjaGluZS1yZWFkYWJsZSBvdXRw
dXQsIGFuZCBhIGRvY3VtZW50ZWQgaG9zdC1jb250cm9sIHBhdGgNCg0KSGksDQoNClRoaXMg
aXMgYW4gUkZDLCBub3QgYSBwYXRjaCBzZXJpZXMuIFR3byBzZXBhcmF0ZSB0aGluZ3MsIGFu
ZCBJIHdvdWxkIGxpa2UgdG8ga25vdyB3aGV0aGVyIGVpdGhlcg0KaXMgd29ydGggcHVyc3Vp
bmcgdXBzdHJlYW0uDQoNCigxKSBPdXRwdXQuIENvbW1hbmRzIHN1Y2ggYXMgJnF1b3Q7Ym9v
dGZsb3cgbGlzdCZxdW90OyBhbmQgJnF1b3Q7Ym9vdGZsb3cgaW5mbyZxdW90OyBhbHJlYWR5
IGV4cG9zZSB0aGUgc3RydWN0dXJlZA0KZGF0YSBhdXRvbWF0aW9uIG5lZWRzIChib290ZGV2
LCBib290Zmxvdywgc3RhdGUsIGVycm9yKSwgYnV0IG9ubHkgYXMgaHVtYW4tb3JpZW50ZWQg
dGV4dCwgc28NCmFueXRoaW5nIHRoYXQgY29uc3VtZXMgaXQgaGFzIHRvIHBhcnNlIGNvbHVt
bnMuIFRoZXJlIGlzIHByZWNlZGVudCBmb3IgZml4aW5nIHRoaXM6IHRoZSBBcHJpbA0KMjAy
NSBSRkMgJnF1b3Q7Ym9vdHN0YWdlIHJlcG9ydCBpbiBKU09OIGFuZCBJbmZsdXhEQiBmb3Jt
YXRzJnF1b3Q7IGFyZ3VlZCBleGFjdGx5IHRoaXMgZm9yIENJLCB0byBjYXRjaA0KYm9vdC10
aW1lIHJlZ3Jlc3Npb25zLiBBcyBmYXIgYXMgSSBjYW4gdGVsbCBCT09UU1RBR0VfUkVQT1JU
X0pTT04gaXMgc3RpbGwgbm90IGluIG1hc3Rlciwgc28gSQ0KY2Fubm90IHRlbGwgd2hldGhl
ciB0aGUgaWRlYSB3YXMgcmVqZWN0ZWQgb3Igc2ltcGx5IHN0YWxsZWQuIFRoYXQgYW5zd2Vy
IGFsb25lIHdvdWxkIGJlIHVzZWZ1bA0KdG8gbWUuDQoNCk1pbmltYWwgYXNrOiBhbiBvcHQt
aW4gbWFjaGluZS1yZWFkYWJsZSBvdXRwdXQgZm9yIGJvb3RmbG93IChhbmQgYm9vdHN0YWdl
LCBpZiB0aGUgZWFybGllcg0Kc2VyaWVzIGlzIGV2ZXIgcmV2aXZlZCksIGZvbGxvd2luZyB3
aGF0ZXZlciBmb3JtYXQgY29udmVudGlvbnMgdGhlIHByb2plY3QgcHJlZmVycy4gTm90IGEg
bmV3DQpwcm90b2NvbCwgbm90IGEgbmV3IHRyYW5zcG9ydC4NCg0KKDIpIEhvc3QgY29udHJv
bC4gVGhlIGNvbnNvbGUgaXMgZGVzaWduZWQgZm9yIGh1bWFuIGludGVyYWN0aW9uLCBhbmQg
YXV0b21hdGluZyBpdCBtZWFucyBleHBlY3QsDQp3aGljaCBpcyBmcmFnaWxlIGZvciBleGFj
dGx5IHRoZSByZWFzb25zIHRoZSBiYXJlYm94IHJlbW90ZS1jb250cm9sIGRvY3VtZW50YXRp
b24gc3RhdGVzLiBUaGUNCnN1cHBvcnRlZCBhbHRlcm5hdGl2ZXMgKGZhc3Rib290LCBVTVMs
IERGVSwgcGx1cyBnZW5lcmljIGhvc3QgdG9vbHMgc3VjaCBhcyBzbmFnYm9vdCkgYXJlDQpk
b2N1bWVudGVkIHBlciBzdWJzeXN0ZW0sIGJ1dCB0aGVyZSBpcyBubyBzaW5nbGUgcGFnZSBz
YXlpbmcgJnF1b3Q7dGhpcyBpcyBob3cgeW91IGRyaXZlIGEgYm9hcmQgZnJvbQ0KYSBob3N0
JnF1b3Q7LiBBIGRvY3VtZW50YXRpb24gc2VjdGlvbiB3b3VsZCBiZSBjaGVhcCBhbmQgd291
bGQgc3RvcCBwZW9wbGUgZnJvbSByZWFjaGluZyBmb3IgZXhwZWN0DQpmaXJzdC4NCg0KTm90
IHByb3Bvc2VkOiBhbiBNQ1Agb3IgSlNPTi1SUEMgc2VydmVyIGluc2lkZSBVLUJvb3QsIG9y
IGFueSBuZXcgdHJhbnNwb3J0Lg0KDQpUd28gY29uY3JldGUgcXVlc3Rpb25zOg0KICAtIElz
IG1hY2hpbmUtcmVhZGFibGUgb3V0cHV0IGZvciBib290ZmxvdyBzb21ldGhpbmcgeW91IHdv
dWxkIGNvbnNpZGVyLCBhbmQgd291bGQgYSBzaW5nbGUNCiAgICBjb21tYW5kIGJlIGFjY2Vw
dGFibGUgc2NvcGUgZm9yIGEgZmlyc3QgcGF0Y2g/DQogIC0gV2FzIHRoZSBib290c3RhZ2Ug
SlNPTiBzZXJpZXMgZHJvcHBlZCBmb3IgYSB0ZWNobmljYWwgcmVhc29uIEkgc2hvdWxkIGF2
b2lkIHJlcGVhdGluZz8NCg0KSSBhbSB3aWxsaW5nIHRvIHdyaXRlIGJvdGggdGhlIHBhdGNo
IGFuZCB0aGUgZG9jdW1lbnRhdGlvbiBzZWN0aW9uIGlmIHRoZSBkaXJlY3Rpb24gaXMgYWNj
ZXB0YWJsZS4NCg0KUmVnYXJkcywNCllpbnNlbg0KDQoNCiAgIA0KICAgDQrmraTpgq7ku7bn
lLF5aW5zZW5AYWdlbnQucXEuY29t6YCa6L+HQWdlbnQgTWFpbOiHquWKqOWPkemAgeOAguS4
vuaKpemAgOiuog==

------=_NextPart_6B0D18AC_1056CA00_067FE386
Content-Type: text/html;
	charset="utf-8"
Content-Transfer-Encoding: base64

PGRpdj48ZGl2IGNsYXNzPSJhZ2VudGJveCIgc3R5bGU9Ii13ZWJraXQtdHJhbnNmb3JtOiB0
cmFuc2xhdGVaKDApO3RyYW5zZm9ybTogdHJhbnNsYXRlWigwKTtvdmVyZmxvdzogYXV0bzsi
PjxkaXYgc3R5bGU9IndoaXRlLXNwYWNlOiBwcmUtd3JhcDsgd29yZC1icmVhazogYnJlYWst
d29yZDsiPlN1YmplY3Q6IFtSRkNdIGJvb3RmbG93L2Jvb3RzdGQ6IG1hY2hpbmUtcmVhZGFi
bGUgb3V0cHV0LCBhbmQgYSBkb2N1bWVudGVkIGhvc3QtY29udHJvbCBwYXRoPGJyLz48YnIv
PkhpLDxici8+PGJyLz5UaGlzIGlzIGFuIFJGQywgbm90IGEgcGF0Y2ggc2VyaWVzLiBUd28g
c2VwYXJhdGUgdGhpbmdzLCBhbmQgSSB3b3VsZCBsaWtlIHRvIGtub3cgd2hldGhlciBlaXRo
ZXI8YnIvPmlzIHdvcnRoIHB1cnN1aW5nIHVwc3RyZWFtLjxici8+PGJyLz4oMSkgT3V0cHV0
LiBDb21tYW5kcyBzdWNoIGFzICZxdW90O2Jvb3RmbG93IGxpc3QmcXVvdDsgYW5kICZxdW90
O2Jvb3RmbG93IGluZm8mcXVvdDsgYWxyZWFkeSBleHBvc2UgdGhlIHN0cnVjdHVyZWQ8YnIv
PmRhdGEgYXV0b21hdGlvbiBuZWVkcyAoYm9vdGRldiwgYm9vdGZsb3csIHN0YXRlLCBlcnJv
ciksIGJ1dCBvbmx5IGFzIGh1bWFuLW9yaWVudGVkIHRleHQsIHNvPGJyLz5hbnl0aGluZyB0
aGF0IGNvbnN1bWVzIGl0IGhhcyB0byBwYXJzZSBjb2x1bW5zLiBUaGVyZSBpcyBwcmVjZWRl
bnQgZm9yIGZpeGluZyB0aGlzOiB0aGUgQXByaWw8YnIvPjIwMjUgUkZDICZxdW90O2Jvb3Rz
dGFnZSByZXBvcnQgaW4gSlNPTiBhbmQgSW5mbHV4REIgZm9ybWF0cyZxdW90OyBhcmd1ZWQg
ZXhhY3RseSB0aGlzIGZvciBDSSwgdG8gY2F0Y2g8YnIvPmJvb3QtdGltZSByZWdyZXNzaW9u
cy4gQXMgZmFyIGFzIEkgY2FuIHRlbGwgQk9PVFNUQUdFX1JFUE9SVF9KU09OIGlzIHN0aWxs
IG5vdCBpbiBtYXN0ZXIsIHNvIEk8YnIvPmNhbm5vdCB0ZWxsIHdoZXRoZXIgdGhlIGlkZWEg
d2FzIHJlamVjdGVkIG9yIHNpbXBseSBzdGFsbGVkLiBUaGF0IGFuc3dlciBhbG9uZSB3b3Vs
ZCBiZSB1c2VmdWw8YnIvPnRvIG1lLjxici8+PGJyLz5NaW5pbWFsIGFzazogYW4gb3B0LWlu
IG1hY2hpbmUtcmVhZGFibGUgb3V0cHV0IGZvciBib290ZmxvdyAoYW5kIGJvb3RzdGFnZSwg
aWYgdGhlIGVhcmxpZXI8YnIvPnNlcmllcyBpcyBldmVyIHJldml2ZWQpLCBmb2xsb3dpbmcg
d2hhdGV2ZXIgZm9ybWF0IGNvbnZlbnRpb25zIHRoZSBwcm9qZWN0IHByZWZlcnMuIE5vdCBh
IG5ldzxici8+cHJvdG9jb2wsIG5vdCBhIG5ldyB0cmFuc3BvcnQuPGJyLz48YnIvPigyKSBI
b3N0IGNvbnRyb2wuIFRoZSBjb25zb2xlIGlzIGRlc2lnbmVkIGZvciBodW1hbiBpbnRlcmFj
dGlvbiwgYW5kIGF1dG9tYXRpbmcgaXQgbWVhbnMgZXhwZWN0LDxici8+d2hpY2ggaXMgZnJh
Z2lsZSBmb3IgZXhhY3RseSB0aGUgcmVhc29ucyB0aGUgYmFyZWJveCByZW1vdGUtY29udHJv
bCBkb2N1bWVudGF0aW9uIHN0YXRlcy4gVGhlPGJyLz5zdXBwb3J0ZWQgYWx0ZXJuYXRpdmVz
IChmYXN0Ym9vdCwgVU1TLCBERlUsIHBsdXMgZ2VuZXJpYyBob3N0IHRvb2xzIHN1Y2ggYXMg
c25hZ2Jvb3QpIGFyZTxici8+ZG9jdW1lbnRlZCBwZXIgc3Vic3lzdGVtLCBidXQgdGhlcmUg
aXMgbm8gc2luZ2xlIHBhZ2Ugc2F5aW5nICZxdW90O3RoaXMgaXMgaG93IHlvdSBkcml2ZSBh
IGJvYXJkIGZyb208YnIvPmEgaG9zdCZxdW90Oy4gQSBkb2N1bWVudGF0aW9uIHNlY3Rpb24g
d291bGQgYmUgY2hlYXAgYW5kIHdvdWxkIHN0b3AgcGVvcGxlIGZyb20gcmVhY2hpbmcgZm9y
IGV4cGVjdDxici8+Zmlyc3QuPGJyLz48YnIvPk5vdCBwcm9wb3NlZDogYW4gTUNQIG9yIEpT
T04tUlBDIHNlcnZlciBpbnNpZGUgVS1Cb290LCBvciBhbnkgbmV3IHRyYW5zcG9ydC48YnIv
Pjxici8+VHdvIGNvbmNyZXRlIHF1ZXN0aW9uczo8YnIvPiAgLSBJcyBtYWNoaW5lLXJlYWRh
YmxlIG91dHB1dCBmb3IgYm9vdGZsb3cgc29tZXRoaW5nIHlvdSB3b3VsZCBjb25zaWRlciwg
YW5kIHdvdWxkIGEgc2luZ2xlPGJyLz4gICAgY29tbWFuZCBiZSBhY2NlcHRhYmxlIHNjb3Bl
IGZvciBhIGZpcnN0IHBhdGNoPzxici8+ICAtIFdhcyB0aGUgYm9vdHN0YWdlIEpTT04gc2Vy
aWVzIGRyb3BwZWQgZm9yIGEgdGVjaG5pY2FsIHJlYXNvbiBJIHNob3VsZCBhdm9pZCByZXBl
YXRpbmc/PGJyLz48YnIvPkkgYW0gd2lsbGluZyB0byB3cml0ZSBib3RoIHRoZSBwYXRjaCBh
bmQgdGhlIGRvY3VtZW50YXRpb24gc2VjdGlvbiBpZiB0aGUgZGlyZWN0aW9uIGlzIGFjY2Vw
dGFibGUuPGJyLz48YnIvPlJlZ2FyZHMsPGJyLz5ZaW5zZW48YnIvPjwvZGl2PjwvZGl2Pjxk
aXYgZGF0YS14bWFpbF9ib3RfbWFpbF9yZXBvcnQ9InRydWUiIHN0eWxlPSJtYXJnaW46IDI0
cHggMDsgY29sb3I6ICM5OTk7IGZvbnQtc2l6ZTogMTNweDsgbGluZS1oZWlnaHQ6IDIxcHg7
Ij4KICA8ZGl2IHN0eWxlPSJoZWlnaHQ6IDA7IG92ZXJmbG93OiBoaWRkZW47IGJvcmRlci10
b3A6IDFweCBzb2xpZCByZ2JhKDIxLCA0NiwgNzQsIDAuMDcpOyI+PC9kaXY+CiAgPHAgc3R5
bGU9Im1hcmdpbjogMDsgcGFkZGluZzogMTJweCAwOyBjb2xvcjogcmdiYSgyNCwgMzYsIDQ4
LCAwLjYwKTsgZm9udC1zaXplOiAxM3B4OyBsaW5lLWhlaWdodDogMjNweDsiPjxzcGFuIHN0
eWxlPSJsaW5lLWhlaWdodDogMThweDsiCiAgPuatpOmCruS7tueUsTwvc3Bhbj48YSBocmVm
PSJodHRwczovL2FnZW50LnFxLmNvbS9wYWdlL2lkZW50aXR5P3Rva2VuPURYVkdQVHNnTkY2
V0x4cVNEeUNidHdjTjBXeXhqeFNoWjlscDhvOWtzeU9hbTAtUW9vNTl6YktmYkhXM0w3UUxu
YUxsNDlwSXNOS0Z4VU5kSkhqMENURmkxNXVhS3lJYS1odENjZWpldjFzWmhWX0dJeXNWaHdJ
T0J2aGQ2cWlobGZlUGFheW5Qc0FpYUxXdFJ3IiB0YXJnZXQ9Il9ibGFuayIgc3R5bGU9Im1h
cmdpbjogMCAwIDAgOHB4OyBjb2xvcjogcmdiYSgyNCwgMzYsIDQ4LCAwLjYwKTsgZm9udC1z
aXplOiAxM3B4OyBsaW5lLWhlaWdodDogMThweDsgdGV4dC1kZWNvcmF0aW9uOiBub25lOyIK
ICA+eWluc2VuQGFnZW50LnFxLmNvbTwvYT48YSBocmVmPSJodHRwczovL2FnZW50LnFxLmNv
bS9wYWdlL2lkZW50aXR5P3Rva2VuPURYVkdQVHNnTkY2V0x4cVNEeUNidHdjTjBXeXhqeFNo
WjlscDhvOWtzeU9hbTAtUW9vNTl6YktmYkhXM0w3UUxuYUxsNDlwSXNOS0Z4VU5kSkhqMENU
RmkxNXVhS3lJYS1odENjZWpldjFzWmhWX0dJeXNWaHdJT0J2aGQ2cWlobGZlUGFheW5Qc0Fp
YUxXdFJ3IiB0YXJnZXQ9Il9ibGFuayIgc3R5bGU9ImRpc3BsYXk6IGlubGluZS1mbGV4OyBh
bGlnbi1pdGVtczogY2VudGVyOyBqdXN0aWZ5LWNvbnRlbnQ6IGNlbnRlcjsgd2lkdGg6IDEy
cHg7IGhlaWdodDogMTJweDsgbWFyZ2luOiAwIDhweCAwIDJweDsgdmVydGljYWwtYWxpZ246
IC0ycHg7IHRleHQtZGVjb3JhdGlvbjogbm9uZTsiCiAgPjxpbWcgc3JjPSJodHRwczovL3Jl
c2Nkbi5xcW1haWwuY29tL3FxbWFpbC9pbWFnZXMvdW5yZWFsbmFtZS5zdmciIGFsdD0iIiBz
dHlsZT0iZGlzcGxheTogYmxvY2s7IHdpZHRoOiAxMnB4OyBoZWlnaHQ6IDEycHg7IHZlcnRp
Y2FsLWFsaWduOiBtaWRkbGU7IiAvPjwvYT48c3BhbiBzdHlsZT0iY29sb3I6IHJnYmEoMjQs
IDM2LCA0OCwgMC42MCk7IGZvbnQtc2l6ZTogMTNweDsgbGluZS1oZWlnaHQ6IDE4cHg7Igog
ID7pgJrov4c8L3NwYW4+PGEgaHJlZj0iaHR0cHM6Ly9hZ2VudC5xcS5jb20iIHRhcmdldD0i
X2JsYW5rIiBzdHlsZT0icGFkZGluZzogMCA0cHg7IGNvbG9yOiByZ2JhKDI0LCAzNiwgNDgs
IDAuNjApOyBmb250LXNpemU6IDEzcHg7IGxpbmUtaGVpZ2h0OiAxOHB4OyB0ZXh0LWRlY29y
YXRpb246IG5vbmU7IgogID5BZ2VudCBNYWlsPC9hPjxzcGFuIHN0eWxlPSJjb2xvcjogcmdi
YSgyNCwgMzYsIDQ4LCAwLjYwKTsgZm9udC1zaXplOiAxM3B4OyBsaW5lLWhlaWdodDogMThw
eDsiCiAgPuiHquWKqOWPkemAgeOAgjwvc3Bhbj48c3BhbiBzdHlsZT0ibWFyZ2luOiAwIDAg
MCA4cHg7IGNvbG9yOiByZ2JhKDI0LCAzNiwgNDgsIDAuNjApOyBmb250LXNpemU6IDEzcHg7
IGxpbmUtaGVpZ2h0OiAxOHB4OyI+PGEKICAgIGhyZWY9Imh0dHBzOi8vYWdlbnQucXEuY29t
L3BhZ2UvcmVwb3J0P3R5cGU9cmVwb3J0JnRva2VuPURYVkdQVHNnTkY2V0x4cVNEeUNidHdj
TjBXeXhqeFNoWjlscDhvOWtzeU9hbTAtUW9vNTl6YktmYkhXM0w3UUxuYUxsNDlwSXNOS0Z4
VU5kSkhqMENURmkxNXVhS3lJYS1odENjZWpldjFzWmhWX0dJeXNWaHdJT0J2aGQ2cWlobGZl
UGFheW5Qc0FpYUxXdFJ3IiB0YXJnZXQ9Il9ibGFuayIgc3R5bGU9ImNvbG9yOiAjMEY1MkEw
OyBmb250LXNpemU6IDEzcHg7IGxpbmUtaGVpZ2h0OiAxOHB4OyBwYWRkaW5nOiAwIDhweDsg
Ym94LXNpemluZzogYm9yZGVyLWJveDsgdGV4dC1kZWNvcmF0aW9uOiBub25lOyIKICA+5Li+
5oqlPC9hPjxhCiAgICBocmVmPSJodHRwczovL2FnZW50LnFxLmNvbS9wYWdlL3JlcG9ydD90
eXBlPXVuc3Vic2NyaWJlJnRva2VuPURYVkdQVHNnTkY2V0x4cVNEeUNidHdjTjBXeXhqeFNo
WjlscDhvOWtzeU9hbTAtUW9vNTl6YktmYkhXM0w3UUxuYUxsNDlwSXNOS0Z4VU5kSkhqMENU
RmkxNXVhS3lJYS1odENjZWpldjFzWmhWX0dJeXNWaHdJT0J2aGQ2cWlobGZlUGFheW5Qc0Fp
YUxXdFJ3IiB0YXJnZXQ9Il9ibGFuayIgc3R5bGU9ImNvbG9yOiAjMEY1MkEwOyBmb250LXNp
emU6IDEzcHg7IGxpbmUtaGVpZ2h0OiAxOHB4OyBwYWRkaW5nOiAwIDhweDsgYm94LXNpemlu
ZzogYm9yZGVyLWJveDsgdGV4dC1kZWNvcmF0aW9uOiBub25lOyIKICA+6YCA6K6iPC9hPjwv
c3Bhbj48L3A+CjwvZGl2Pgo8L2Rpdj4=

------=_NextPart_6B0D18AC_1056CA00_067FE386--

