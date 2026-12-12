Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81CFE606A329
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 07:02:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=D0iAfZJ+;
	dkim=pass (2048-bit key, unprotected) header.d=iakov.de header.i=@iakov.de header.a=rsa-sha256 header.s=mail header.b=aIoZ+DhB
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5B93281F27;
	Sat, 12 Dec 2026 07:02:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IKY3L3LpuOfb; Sat, 12 Dec 2026 07:02:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 118A981F3A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797058963;
	b=aWb5zYqdPloNNzwjfSqBUrtlQ2EEOBaHXKfW9vcml9EJg8ylaJPCUq8KeNDKBoBQTBhx
	 2yH6d1s/nYNiAEuKcH3jJaOZAXBP9XRbrhXghlJ/FPuP01W6U0/r+6xFMtzpU0mxnpL3U
	 nbAPl6IltMKLmCSRrmbYo4yevYybBTz6j6i3T/MB//eJjVQjuzdmOb/JgSrjqvUHXdoTz
	 hI0s+Pn/4IH5gu3rvl5HPJvdui6b/Gc3bxCQ+6VNnG6s7uBbRvsOuvB17feZ4B55s7aVu
	 TBOef0Py44gkIToFU5EVMQJCdEsyEYk75GhcbIH1vsulp4EbN+ZCRUCBdKe+RVOuCNA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797058963;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 From:DKIM-Signature:Content-Type:X-Forward:Date:Cc:To:MIME-Version:
	 Message-ID:Subject:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=2pkUqBIFoOQB5FxsGUKhBswbdASb6Kn/XW5KSfeF2gw=;
	b=Gh7t/IfzBvDmUjr1CEwGrRKwVlvQ+7190A7eaBzKYfZMGZla5wDttrXa7U21DE4nBtaA
	 m9BwMFXNfr+kgeEcqWuGxapkz3yXv0JtquHlSmPVTcwrqmgvT+fcBawWCxIhgbtv0RAtg
	 Z2qz5zwcYMxd/H8Lz984VSwg415/aE1PfuX6wF/gU7tf98rQPSri5i4K0MCj+qiWQsOJl
	 89EK5+15DQbhYzEFKiJBzumJEZcbk9p2NTHIwieFJdYLu7x3Bsl5S6rnj3FbrOwzqcTg+
	 6MBCKrqHXdD7qfGM9MIxIHUroIqG2ekj/qfXLoc1+MsWKxLGVL+jnKgxoMFTT4GUrRA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=iakov.de;
	dkim=pass header.d=iakov.de header.i=@iakov.de header.a=rsa-sha256 header.s=mail header.b=aIoZ+DhB;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797058963;
	bh=2pkUqBIFoOQB5FxsGUKhBswbdASb6Kn/XW5KSfeF2gw=;
	h=From:Date:Cc:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=D0iAfZJ+imhmcrOdIr6Nzx8R37/BNjdH5M2fVCSBsxOYFkW9JX36Nb2kVpB2mIi7t
	 Baj2q9geAJ3ec6IY0xmgjrsbkQ/UM5TKneMQVAuQGKCq4ZL41UrcFRcUapfB2zyXt0
	 VhxEgMJumMjoh10wizdJnzqfbJE8dST4/+m5pkok1G0hl3zcZ0E3E7ILgHX3zsPTqj
	 ResIPcY8ev9HSC6EYj6MUnm7CV4qK3KweTNo5pgfzQ0C0+Pil9X2KpoG+EMN/endpt
	 8ec+/x4jHRJFcs+ltE+TN342U3e1TB5ElgHAoHDIuSNsVXys5iA7Sggbj4Dfo1ikJl
	 ssJp4JeWZ2Mug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 118A981F3A;
	Sat, 12 Dec 2026 07:02:43 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2A606750
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 01:02:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1657681E47
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 01:02:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Fwcuj3NefYmA for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 01:02:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EB1D88146D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a01:4f8:1c16:3e8f::1"
X-Greylist: delayed 421 seconds by postgrey-1.37 at util1.osuosl.org;
 Sat, 12 Dec 2026 01:02:41 UTC
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=iakov.de
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iakov.de header.i=@iakov.de header.a=rsa-sha256
 header.s=mail header.b=aIoZ+DhB
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:4f8:1c16:3e8f::1; helo=mail.iakov.de;
 envelope-from=iakov@iakov.de; receiver=<UNKNOWN> 
Received: from mail.iakov.de (mail.iakov.de [IPv6:2a01:4f8:1c16:3e8f::1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EB1D88146D
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 01:02:41 +0000 (UTC)
From: "iakov" <iakov@iakov.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iakov.de; s=mail;
 t=1797036931;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
 bh=2pkUqBIFoOQB5FxsGUKhBswbdASb6Kn/XW5KSfeF2gw=;
 b=aIoZ+DhBXCp0+vmGyzvQPaGhZBvpO9idAgYjyNTOInkXF80/8RfDUfEJuMCdUxEcY00v43
 Voo0VvdQV4RK4PSK5Helj6J1E49730wIcMZOIF1iKcIS6fcaW/gIwgJRCD1o7Bi6EHrN/4
 UR7fK5xE8pxBtQTL8h8OmGKT2HJu1acFWuInRQAd89x2CjKKrU0hU5Y0BcUJbtiwTi0v4M
 EQSnSQEbMsxq0yJHrJzQ0dc98B/0NmT0l33siRzhFm0z4QSCjGm7I3O8+UZdbDeIvgmyQX
 aYcEEF/6365lMzmzJRkekHcV1OIjohagqAnZNY362107EqeJ10DV1bCdxjYSBA==
Content-Type: multipart/mixed;
 boundary="----=_=-_OpenGroupware_org_NGMime-1185070-1797036931.023049-5------"
X-Forward: 127.0.0.1
Date: Sat, 12 Dec 2026 01:55:31 +0100
Cc: "Tom Rini" <trini@konsulko.com>, "Mark Kettenis" <kettenis@openbsd.org>,
 "Janne Grunau" <j@jannau.net>, "Peng Fan" <peng.fan@nxp.com>,
 "Ye Li" <ye.li@nxp.com>
To: u-boot@lists.u-boot-project.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <ad93be56-7d0f-ef0f-6c46-3c0d3bca337a@iakov.de>
Subject: [PATCH] =?utf-8?q?iommu=3A?= Fix IOMMU setup for PCI devices without
 a DT node
X-Mailman-Approved-At: Sat, 12 Dec 2026 07:02:22 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

------=_=-_OpenGroupware_org_NGMime-1185070-1797036931.023049-5------
Content-Type: text/plain; charset=utf-8



------=_=-_OpenGroupware_org_NGMime-1185070-1797036931.023049-5------
Content-Type: text/x-patch
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="iommu-fix-setupfor-pci-devices-without-a-DT-1.patch"
Content-Length: 4809

RnJvbTogIklha292IEtob2xvZGtvdiIgPGlha292QGlha292LmRlPgoKQ29tbWl0IGVmYzli
ZTc3ZDg1MSAoImlvbW11OiBWYWxpZGF0ZSBkZXZpY2UgdHJlZSBub2RlIGluCmRldl9pb21t
dV9lbmFibGUiKSByZXR1cm5zIGVhcmx5IGZvciBkZXZpY2VzIHdpdGhvdXQgYSBkZXZpY2Ug
dHJlZQpub2RlLiBQQ0kgZGV2aWNlcyBmb3VuZCBieSBidXMgZW51bWVyYXRpb24gaGF2ZSBu
byBub2RlLCBzbyB0aGUKaW9tbXUtbWFwIGxvb2t1cCBpbiBkZXZfcGNpX2lvbW11X2VuYWJs
ZSgpIGlzIG5ldmVyIHJlYWNoZWQgYW5kIHRoZXNlCmRldmljZXMgYXJlIGxlZnQgd2l0aG91
dCBhbiBJT01NVS4KCk9uIEFwcGxlIHNpbGljb24gdGhpcyBicmVha3MgdGhlIFBDSWUgeEhD
SSBjb250cm9sbGVyIChBU01lZGlhIEFTTTIxNDIpCmJlaGluZCB0aGUgdHlwZS1BIHBvcnRz
OiBpdHMgREFSVCBpcyBuZXZlciBzZXQgdXAsIGV2ZXJ5IERNQSBmYXVsdHMKYW5kIG5vIFVT
QiBkZXZpY2Ugb24gdGhvc2UgcG9ydHMgaXMgZGV0ZWN0ZWQuCgpEbyB0aGUgaW9tbXUtbWFw
IGxvb2t1cCBmb3Igbm9kZS1sZXNzIFBDSSBkZXZpY2VzIGJlZm9yZSByZXR1cm5pbmcuCkFk
ZCBhIHNhbmRib3ggdGVzdCB3aXRoIHN1Y2ggYSBkZXZpY2UuCgpGaXhlczogZWZjOWJlNzdk
ODUxICgiaW9tbXU6IFZhbGlkYXRlIGRldmljZSB0cmVlIG5vZGUgaW4gZGV2X2lvbW11X2Vu
YWJsZSIpClNpZ25lZC1vZmYtYnk6IElha292IEtob2xvZGtvdiA8aWFrb3ZAaWFrb3YuZGU+
Ci0tLQpUZXN0ZWQgb24gYSBNYWMgbWluaSAoTTIgUHJvLCBNYWMxNCwxMikgb24gdG9wIG9m
IGFzYWhpLXYyMDI2LjA3LTEgYW5kCmFzYWhpLXYyMDI2LjA3LTM6IGRldmljZXMgb24gdGhl
IHR5cGUtQSBwb3J0cyB3b3JrIGFnYWluIGFuZCB0aGUgc3RhbGUKREFSVCB0cmFuc2xhdGlv
biBmYXVsdCBubyBsb25nZXIgc2hvd3MgdXAgaW4gdGhlIExpbnV4IGxvZy4KVGhlIG5ldyBz
YW5kYm94IHRlc3QgZmFpbHMgd2l0aG91dCB0aGlzIGZpeCBhbmQgcGFzc2VzIHdpdGggaXQu
CgogYXJjaC9zYW5kYm94L2R0cy90ZXN0LmR0cyAgICB8ICAyICsrCiBkcml2ZXJzL2lvbW11
L2lvbW11LXVjbGFzcy5jIHwgIDggKysrKysrKy0KIHRlc3QvZG0vaW9tbXUuYyAgICAgICAg
ICAgICAgfCAyMyArKysrKysrKysrKysrKysrKysrKysrKwogMyBmaWxlcyBjaGFuZ2VkLCAz
MiBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvYXJjaC9zYW5k
Ym94L2R0cy90ZXN0LmR0cyBiL2FyY2gvc2FuZGJveC9kdHMvdGVzdC5kdHMKaW5kZXggNDc3
OTNkN2VhZC4uMjk1MGQzNmQxZSAxMDA2NDQKLS0tIGEvYXJjaC9zYW5kYm94L2R0cy90ZXN0
LmR0cworKysgYi9hcmNoL3NhbmRib3gvZHRzL3Rlc3QuZHRzCkBAIC0xNTAxLDYgKzE1MDEs
OCBAQAogCQlzYW5kYm94LGRldi1pbmZvID0gPDB4MDggMHgwMCAweDEyMzQgMHg1Njc4CiAJ
CQkJICAgIDB4MGMgMHgwMCAweDEyMzQgMHg1Njc4CiAJCQkJICAgIDB4MTAgMHgwMCAweDEy
MzQgMHg1Njc4PjsKKwkJLyogT25seSAwMTowYy4wLCB3aGljaCBoYXMgbm8gZGV2aWNlIHRy
ZWUgbm9kZSAqLworCQlpb21tdS1tYXAgPSA8MHgwMTYwICZpb21tdSAwIDE+OwogCQlwY2lA
MTAsMCB7CiAJCQlyZWcgPSA8MHg4MDAwIDAgMCAwIDA+OwogCQl9OwpkaWZmIC0tZ2l0IGEv
ZHJpdmVycy9pb21tdS9pb21tdS11Y2xhc3MuYyBiL2RyaXZlcnMvaW9tbXUvaW9tbXUtdWNs
YXNzLmMKaW5kZXggMzFiNDBlNTcxMy4uMTU1Njg5ZDc2OSAxMDA2NDQKLS0tIGEvZHJpdmVy
cy9pb21tdS9pb21tdS11Y2xhc3MuYworKysgYi9kcml2ZXJzL2lvbW11L2lvbW11LXVjbGFz
cy5jCkBAIC03OSw4ICs3OSwxNCBAQCBpbnQgZGV2X2lvbW11X2VuYWJsZShzdHJ1Y3QgdWRl
dmljZSAqZGV2KQogCWNvbnN0IHN0cnVjdCBpb21tdV9vcHMgKm9wczsKIAlpbnQgaSwgY291
bnQsIHJldCA9IDA7CiAKLQlpZiAoIWRldl9oYXNfb2Zub2RlKGRldikpCisJaWYgKCFkZXZf
aGFzX29mbm9kZShkZXYpKSB7CisjaWYgQ09ORklHX0lTX0VOQUJMRUQoUENJKQorCQkvKiBF
bnVtZXJhdGVkIFBDSSBkZXZpY2VzIGhhdmUgbm8gbm9kZTsgdXNlIGlvbW11LW1hcCAqLwor
CQlpZiAoZGV2aWNlX2lzX29uX3BjaV9idXMoZGV2KSkKKwkJCXJldHVybiBkZXZfcGNpX2lv
bW11X2VuYWJsZShkZXYpOworI2VuZGlmCiAJCXJldHVybiAwOworCX0KIAogCWNvdW50ID0g
ZGV2X2NvdW50X3BoYW5kbGVfd2l0aF9hcmdzKGRldiwgImlvbW11cyIsCiAJCQkJCSAgICAi
I2lvbW11LWNlbGxzIiwgMCk7CmRpZmYgLS1naXQgYS90ZXN0L2RtL2lvbW11LmMgYi90ZXN0
L2RtL2lvbW11LmMKaW5kZXggYzVkZDkxN2YwMC4uYzhlYmI1NmY0ZSAxMDA2NDQKLS0tIGEv
dGVzdC9kbS9pb21tdS5jCisrKyBiL3Rlc3QvZG0vaW9tbXUuYwpAQCAtNCwxMCArNCwxMiBA
QAogICovCiAKICNpbmNsdWRlIDxkbS5oPgorI2luY2x1ZGUgPGRtL2RldmljZS1pbnRlcm5h
bC5oPgogI2luY2x1ZGUgPGRtL3Rlc3QuaD4KICNpbmNsdWRlIDxkbS91Y2xhc3MtaW50ZXJu
YWwuaD4KICNpbmNsdWRlIDxpb21tdS5oPgogI2luY2x1ZGUgPG1hbGxvYy5oPgorI2luY2x1
ZGUgPHBjaS5oPgogI2luY2x1ZGUgPHRlc3QvdGVzdC5oPgogI2luY2x1ZGUgPHRlc3QvdXQu
aD4KICNpbmNsdWRlIDxhc20vaW8uaD4KQEAgLTk3LDMgKzk5LDI0IEBAIHN0YXRpYyBpbnQg
ZG1fdGVzdF9pb21tdV9wY2lfbm9pb21tdShzdHJ1Y3QgdW5pdF90ZXN0X3N0YXRlICp1dHMp
CiAJcmV0dXJuIDA7CiB9CiBETV9URVNUKGRtX3Rlc3RfaW9tbXVfcGNpX25vaW9tbXUsIFVU
Rl9TQ0FOX0ZEVCk7CisKK3N0YXRpYyBpbnQgZG1fdGVzdF9pb21tdV9wY2lfbm9ub2RlKHN0
cnVjdCB1bml0X3Rlc3Rfc3RhdGUgKnV0cykKK3sKKwlzdHJ1Y3QgdWRldmljZSAqYnVzLCAq
ZGV2LCAqaW9tbXU7CisKKwl1dF9hc3NlcnRvayh1Y2xhc3NfZmluZF9kZXZpY2UoVUNMQVNT
X0lPTU1VLCAwLCAmaW9tbXUpKTsKKwl1dF9hc3NlcnQoIShkZXZfZ2V0X2ZsYWdzKGlvbW11
KSAmIERNX0ZMQUdfQUNUSVZBVEVEKSk7CisKKwkvKiBUaGlzIGRldmljZSBpcyBmb3VuZCBi
eSBidXMgZW51bWVyYXRpb24gYW5kIGhhcyBubyBub2RlICovCisJdXRfYXNzZXJ0b2sodWNs
YXNzX2dldF9kZXZpY2VfYnlfc2VxKFVDTEFTU19QQ0ksIDEsICZidXMpKTsKKwl1dF9hc3Nl
cnRvayhkbV9wY2lfYnVzX2ZpbmRfYmRmKFBDSV9CREYoMSwgMHgwYywgMCksICZkZXYpKTsK
Kwl1dF9hc3NlcnQoIWRldl9oYXNfb2Zub2RlKGRldikpOworCisJLyogUHJvYmluZyBpdCBw
cm9iZXMgdGhlIElPTU1VIHRocm91Z2ggdGhlIGJ1cyAiaW9tbXUtbWFwIiBwcm9wZXJ0eSAq
LworCXV0X2Fzc2VydG9rKGRldmljZV9wcm9iZShkZXYpKTsKKwl1dF9hc3NlcnQoZGV2X2dl
dF9mbGFncyhpb21tdSkgJiBETV9GTEFHX0FDVElWQVRFRCk7CisJdXRfYXNzZXJ0ZXFfcHRy
KGlvbW11LCBkZXYtPmlvbW11KTsKKworCXJldHVybiAwOworfQorRE1fVEVTVChkbV90ZXN0
X2lvbW11X3BjaV9ub25vZGUsIFVURl9TQ0FOX0ZEVCk7Ci0tIAoyLjU2LjEKCg==

------=_=-_OpenGroupware_org_NGMime-1185070-1797036931.023049-5------
Content-Type: text/x-patch
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="iommu-fix-setupfor-pci-devices-without-a-DT.patch"
Content-Length: 4809

RnJvbTogIklha292IEtob2xvZGtvdiIgPGlha292QGlha292LmRlPgoKQ29tbWl0IGVmYzli
ZTc3ZDg1MSAoImlvbW11OiBWYWxpZGF0ZSBkZXZpY2UgdHJlZSBub2RlIGluCmRldl9pb21t
dV9lbmFibGUiKSByZXR1cm5zIGVhcmx5IGZvciBkZXZpY2VzIHdpdGhvdXQgYSBkZXZpY2Ug
dHJlZQpub2RlLiBQQ0kgZGV2aWNlcyBmb3VuZCBieSBidXMgZW51bWVyYXRpb24gaGF2ZSBu
byBub2RlLCBzbyB0aGUKaW9tbXUtbWFwIGxvb2t1cCBpbiBkZXZfcGNpX2lvbW11X2VuYWJs
ZSgpIGlzIG5ldmVyIHJlYWNoZWQgYW5kIHRoZXNlCmRldmljZXMgYXJlIGxlZnQgd2l0aG91
dCBhbiBJT01NVS4KCk9uIEFwcGxlIHNpbGljb24gdGhpcyBicmVha3MgdGhlIFBDSWUgeEhD
SSBjb250cm9sbGVyIChBU01lZGlhIEFTTTIxNDIpCmJlaGluZCB0aGUgdHlwZS1BIHBvcnRz
OiBpdHMgREFSVCBpcyBuZXZlciBzZXQgdXAsIGV2ZXJ5IERNQSBmYXVsdHMKYW5kIG5vIFVT
QiBkZXZpY2Ugb24gdGhvc2UgcG9ydHMgaXMgZGV0ZWN0ZWQuCgpDaGFuZ2VzOgogIGlvbW11
LW1hcCBsb29rdXAgZm9yIG5vZGUtbGVzcyBQQ0kgZGV2aWNlcyBiZWZvcmUgcmV0dXJuaW5n
LgogIGEgc2FuZGJveCB0ZXN0IHdpdGggc3VjaCBhIGRldmljZS4KCkZpeGVzOiBlZmM5YmU3
N2Q4NTEgKCJpb21tdTogVmFsaWRhdGUgZGV2aWNlIHRyZWUgbm9kZSBpbiBkZXZfaW9tbXVf
ZW5hYmxlIikKU2lnbmVkLW9mZi1ieTogSWFrb3YgS2hvbG9ka292IDxpYWtvdkBpYWtvdi5k
ZT4KLS0tClRlc3RlZCBvbiBhIE1hYyBtaW5pIChNMiBQcm8sIE1hYzE0LDEyKSBvbiB0b3Ag
b2YgYXNhaGktdjIwMjYuMDctMSBhbmQKYXNhaGktdjIwMjYuMDctMzogZGV2aWNlcyBvbiB0
aGUgdHlwZS1BIHBvcnRzIHdvcmsgYWdhaW4gYW5kIHRoZSBzdGFsZQpEQVJUIHRyYW5zbGF0
aW9uIGZhdWx0IG5vIGxvbmdlciBzaG93cyB1cCBpbiB0aGUgTGludXggbG9nLgpUaGUgbmV3
IHNhbmRib3ggdGVzdCBmYWlscyB3aXRob3V0IHRoaXMgZml4IGFuZCBwYXNzZXMgd2l0aCBp
dC4KCiBhcmNoL3NhbmRib3gvZHRzL3Rlc3QuZHRzICAgIHwgIDIgKysKIGRyaXZlcnMvaW9t
bXUvaW9tbXUtdWNsYXNzLmMgfCAgOCArKysrKysrLQogdGVzdC9kbS9pb21tdS5jICAgICAg
ICAgICAgICB8IDIzICsrKysrKysrKysrKysrKysrKysrKysrCiAzIGZpbGVzIGNoYW5nZWQs
IDMyIGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9hcmNoL3Nh
bmRib3gvZHRzL3Rlc3QuZHRzIGIvYXJjaC9zYW5kYm94L2R0cy90ZXN0LmR0cwppbmRleCA0
Nzc5M2Q3ZWFkLi4yOTUwZDM2ZDFlIDEwMDY0NAotLS0gYS9hcmNoL3NhbmRib3gvZHRzL3Rl
c3QuZHRzCisrKyBiL2FyY2gvc2FuZGJveC9kdHMvdGVzdC5kdHMKQEAgLTE1MDEsNiArMTUw
MSw4IEBACiAJCXNhbmRib3gsZGV2LWluZm8gPSA8MHgwOCAweDAwIDB4MTIzNCAweDU2NzgK
IAkJCQkgICAgMHgwYyAweDAwIDB4MTIzNCAweDU2NzgKIAkJCQkgICAgMHgxMCAweDAwIDB4
MTIzNCAweDU2Nzg+OworCQkvKiBPbmx5IDAxOjBjLjAsIHdoaWNoIGhhcyBubyBkZXZpY2Ug
dHJlZSBub2RlICovCisJCWlvbW11LW1hcCA9IDwweDAxNjAgJmlvbW11IDAgMT47CiAJCXBj
aUAxMCwwIHsKIAkJCXJlZyA9IDwweDgwMDAgMCAwIDAgMD47CiAJCX07CmRpZmYgLS1naXQg
YS9kcml2ZXJzL2lvbW11L2lvbW11LXVjbGFzcy5jIGIvZHJpdmVycy9pb21tdS9pb21tdS11
Y2xhc3MuYwppbmRleCAzMWI0MGU1NzEzLi4xNTU2ODlkNzY5IDEwMDY0NAotLS0gYS9kcml2
ZXJzL2lvbW11L2lvbW11LXVjbGFzcy5jCisrKyBiL2RyaXZlcnMvaW9tbXUvaW9tbXUtdWNs
YXNzLmMKQEAgLTc5LDggKzc5LDE0IEBAIGludCBkZXZfaW9tbXVfZW5hYmxlKHN0cnVjdCB1
ZGV2aWNlICpkZXYpCiAJY29uc3Qgc3RydWN0IGlvbW11X29wcyAqb3BzOwogCWludCBpLCBj
b3VudCwgcmV0ID0gMDsKIAotCWlmICghZGV2X2hhc19vZm5vZGUoZGV2KSkKKwlpZiAoIWRl
dl9oYXNfb2Zub2RlKGRldikpIHsKKyNpZiBDT05GSUdfSVNfRU5BQkxFRChQQ0kpCisJCS8q
IEVudW1lcmF0ZWQgUENJIGRldmljZXMgaGF2ZSBubyBub2RlOyB1c2UgaW9tbXUtbWFwICov
CisJCWlmIChkZXZpY2VfaXNfb25fcGNpX2J1cyhkZXYpKQorCQkJcmV0dXJuIGRldl9wY2lf
aW9tbXVfZW5hYmxlKGRldik7CisjZW5kaWYKIAkJcmV0dXJuIDA7CisJfQogCiAJY291bnQg
PSBkZXZfY291bnRfcGhhbmRsZV93aXRoX2FyZ3MoZGV2LCAiaW9tbXVzIiwKIAkJCQkJICAg
ICIjaW9tbXUtY2VsbHMiLCAwKTsKZGlmZiAtLWdpdCBhL3Rlc3QvZG0vaW9tbXUuYyBiL3Rl
c3QvZG0vaW9tbXUuYwppbmRleCBjNWRkOTE3ZjAwLi5jOGViYjU2ZjRlIDEwMDY0NAotLS0g
YS90ZXN0L2RtL2lvbW11LmMKKysrIGIvdGVzdC9kbS9pb21tdS5jCkBAIC00LDEwICs0LDEy
IEBACiAgKi8KIAogI2luY2x1ZGUgPGRtLmg+CisjaW5jbHVkZSA8ZG0vZGV2aWNlLWludGVy
bmFsLmg+CiAjaW5jbHVkZSA8ZG0vdGVzdC5oPgogI2luY2x1ZGUgPGRtL3VjbGFzcy1pbnRl
cm5hbC5oPgogI2luY2x1ZGUgPGlvbW11Lmg+CiAjaW5jbHVkZSA8bWFsbG9jLmg+CisjaW5j
bHVkZSA8cGNpLmg+CiAjaW5jbHVkZSA8dGVzdC90ZXN0Lmg+CiAjaW5jbHVkZSA8dGVzdC91
dC5oPgogI2luY2x1ZGUgPGFzbS9pby5oPgpAQCAtOTcsMyArOTksMjQgQEAgc3RhdGljIGlu
dCBkbV90ZXN0X2lvbW11X3BjaV9ub2lvbW11KHN0cnVjdCB1bml0X3Rlc3Rfc3RhdGUgKnV0
cykKIAlyZXR1cm4gMDsKIH0KIERNX1RFU1QoZG1fdGVzdF9pb21tdV9wY2lfbm9pb21tdSwg
VVRGX1NDQU5fRkRUKTsKKworc3RhdGljIGludCBkbV90ZXN0X2lvbW11X3BjaV9ub25vZGUo
c3RydWN0IHVuaXRfdGVzdF9zdGF0ZSAqdXRzKQoreworCXN0cnVjdCB1ZGV2aWNlICpidXMs
ICpkZXYsICppb21tdTsKKworCXV0X2Fzc2VydG9rKHVjbGFzc19maW5kX2RldmljZShVQ0xB
U1NfSU9NTVUsIDAsICZpb21tdSkpOworCXV0X2Fzc2VydCghKGRldl9nZXRfZmxhZ3MoaW9t
bXUpICYgRE1fRkxBR19BQ1RJVkFURUQpKTsKKworCS8qIFRoaXMgZGV2aWNlIGlzIGZvdW5k
IGJ5IGJ1cyBlbnVtZXJhdGlvbiBhbmQgaGFzIG5vIG5vZGUgKi8KKwl1dF9hc3NlcnRvayh1
Y2xhc3NfZ2V0X2RldmljZV9ieV9zZXEoVUNMQVNTX1BDSSwgMSwgJmJ1cykpOworCXV0X2Fz
c2VydG9rKGRtX3BjaV9idXNfZmluZF9iZGYoUENJX0JERigxLCAweDBjLCAwKSwgJmRldikp
OworCXV0X2Fzc2VydCghZGV2X2hhc19vZm5vZGUoZGV2KSk7CisKKwkvKiBQcm9iaW5nIGl0
IHByb2JlcyB0aGUgSU9NTVUgdGhyb3VnaCB0aGUgYnVzICJpb21tdS1tYXAiIHByb3BlcnR5
ICovCisJdXRfYXNzZXJ0b2soZGV2aWNlX3Byb2JlKGRldikpOworCXV0X2Fzc2VydChkZXZf
Z2V0X2ZsYWdzKGlvbW11KSAmIERNX0ZMQUdfQUNUSVZBVEVEKTsKKwl1dF9hc3NlcnRlcV9w
dHIoaW9tbXUsIGRldi0+aW9tbXUpOworCisJcmV0dXJuIDA7Cit9CitETV9URVNUKGRtX3Rl
c3RfaW9tbXVfcGNpX25vbm9kZSwgVVRGX1NDQU5fRkRUKTsKLS0gCjIuNTYuMQoK

------=_=-_OpenGroupware_org_NGMime-1185070-1797036931.023049-5--------

